// lib/main.dart

import 'package:fantacy11/ChoiceScreen/ChoiceScreen.dart';
import 'package:fantacy11/features/app_navigation/app_navigation.dart';
import 'package:fantacy11/generated/l10n.dart';
import 'package:fantacy11/predictFlow/AuthStorage/authStorage.dart';
import 'package:fantacy11/predictFlow/PredictScreens/BottomNavScreen/BottomNavScreen.dart';
import 'package:fantacy11/predictFlow/PredictScreens/LoginScreens/LoginView.dart';
import 'package:fantacy11/predictFlow/PredictScreens/ProtfolioScreens/MarketTickerService.dart';
import 'package:fantacy11/predictFlow/Predict_Utils/App_Theme/App_Theme.dart';
import 'package:fantacy11/predictFlow/Predict_Utils/ColorHandlers/Apptheme.dart';
import 'package:fantacy11/predictFlow/ViewModel/BookmarkVM.dart';
import 'package:fantacy11/predictFlow/ViewModel/CancelOrderVM.dart';
import 'package:fantacy11/predictFlow/ViewModel/CategoryVM.dart';
import 'package:fantacy11/predictFlow/ViewModel/EventVM.dart';
import 'package:fantacy11/predictFlow/ViewModel/MarketChartVM.dart';
import 'package:fantacy11/predictFlow/ViewModel/UserVM.dart';
import 'package:fantacy11/predictFlow/ViewModel/authVM.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'FantasyVM/LeaderboardVM.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeController()),
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => EventViewModel()),
        ChangeNotifierProvider(create: (_) => CategoryViewModel()),
        ChangeNotifierProvider(create: (_) => UserViewModel()),
        ChangeNotifierProvider(create: (_) => MarketDataViewModel()),
        ChangeNotifierProvider(create: (_) => BookmarkViewModel()),
        ChangeNotifierProvider(create: (_) => MarketTickerService()),
        ChangeNotifierProvider(create: (_) => CancelOrderViewModel()),
        ChangeNotifierProvider(create: (_) => LeaderboardViewModel()),
      ],
      child: Consumer<ThemeController>(
        builder: (context, themeController, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Predict365',
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
            locale: const Locale('en'),
            // theme: appTheme,
            theme: themeController.isDarkMode
                ? Apptheme.darkThemeData
                : Apptheme.lightThemeData,
            themeMode: themeController.isDarkMode
                ? ThemeMode.dark
                : ThemeMode.light,
            home: const _AuthGate(),
          );
        },
      ),
    );
  }
}

// ── Auth + Flow Gate ──────────────────────────────────────────────
//
// Decision tree on every cold start:
//
//   ┌─ no saved flow ───────────────────► FlowSelectionScreen
//   │
//   ├─ flow='predict' + not logged in ──► LoginScreen
//   ├─ flow='predict' + logged in ──────► MainNavigationPage
//   │
//   ├─ flow='fantasy' + not logged in ──► Fantasy11  (own login inside)
//   └─ flow='fantasy' + logged in ──────► AppNavigation
//
// ─────────────────────────────────────────────────────────────────
class _AuthGate extends StatelessWidget {
  const _AuthGate();

  Future<_StartState> _resolve() async {
    final flow     = await AuthStorage.instance.getFlow();
    final loggedIn = await AuthStorage.instance.isLoggedIn();
    return _StartState(flow: flow, loggedIn: loggedIn);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_StartState>(
      future: _resolve(),
      builder: (context, snapshot) {

        // ── Loading splash ──
        if (!snapshot.hasData) {
          return const Scaffold(
            backgroundColor: Color(0xFF0D0D0D),
            body: Center(
              child: CircularProgressIndicator(
                color: Color(0xFFF5A623),
                strokeWidth: 2.5,
              ),
            ),
          );
        }

        final state = snapshot.data!;

        // ── No flow chosen yet ──
        if (state.flow == null) return const FlowSelectionScreen();

        // ── Predict365 flow ──
        if (state.flow == 'predict') {
          return state.loggedIn
              ? const MainNavigationPage()
              : const LoginScreen();
        }

        // ── Fantasy11 flow ──
        if (state.flow == 'fantasy') {
          return state.loggedIn
              ? const Fantasy11()
              : const Fantasy11();
        }

        // ── Fallback ──
        return const FlowSelectionScreen();
      },
    );
  }
}

class _StartState {
  final String? flow;
  final bool loggedIn;
  const _StartState({required this.flow, required this.loggedIn});
}