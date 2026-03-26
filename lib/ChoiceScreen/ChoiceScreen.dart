// lib/ChoiceScreen/ChoiceScreen.dart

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

// ─────────────────────────────────────────────────────────────────
//  FLOW SELECTION SCREEN
//  UI  : White bg, logo, "Select Category", two full-bleed image cards
//  Logic: identical to the previous dark card version — saves flow
//         to AuthStorage then routes based on login state.
// ─────────────────────────────────────────────────────────────────
class FlowSelectionScreen extends StatefulWidget {
  const FlowSelectionScreen({super.key});

  @override
  State<FlowSelectionScreen> createState() => _FlowSelectionScreenState();
}

class _FlowSelectionScreenState extends State<FlowSelectionScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _ctrl;
  late Animation<double>   _headerFade;
  late Animation<Offset>   _card1Slide;
  late Animation<double>   _card1Fade;
  late Animation<Offset>   _card2Slide;
  late Animation<double>   _card2Fade;

  bool _navigating = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _headerFade = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
    );
    _card1Fade  = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.2, 0.65, curve: Curves.easeOut),
    );
    _card1Slide = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.2, 0.7, curve: Curves.easeOutCubic),
    ));
    _card2Fade  = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.4, 0.85, curve: Curves.easeOut),
    );
    _card2Slide = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.4, 0.9, curve: Curves.easeOutCubic),
    ));

    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  // ── Same navigation logic as before ──────────────────────────

  Future<void> _goToPredict() async {
    if (_navigating) return;
    _navigating = true;
    await AuthStorage.instance.saveFlow('predict');
    if (!mounted) return;
    final loggedIn = await AuthStorage.instance.isLoggedIn();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      _fadeRoute(loggedIn ? const MyApp() : const MyApp()),
          (route) => false,
    );
  }

  Future<void> _goToFantasy() async {
    if (_navigating) return;
    _navigating = true;
    await AuthStorage.instance.saveFlow('fantasy');
    if (!mounted) return;
    final loggedIn = await AuthStorage.instance.isLoggedIn();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      _fadeRoute(loggedIn ? const Fantasy11() : const Fantasy11()),
          (route) => false,
    );
  }

  PageRouteBuilder _fadeRoute(Widget page) => PageRouteBuilder(
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (_, anim, __, child) =>
        FadeTransition(opacity: anim, child: child),
    transitionDuration: const Duration(milliseconds: 350),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── LOGO HEADER ─────────────────────────────────────
            FadeTransition(
              opacity: _headerFade,
              child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Image.asset('assets/images/unologo.png')
              ),
            ),

            const SizedBox(height: 28),

            // ── TITLE ────────────────────────────────────────────
            FadeTransition(
              opacity: _headerFade,
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Select Category',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1A1A),
                    letterSpacing: -0.4,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ── CARDS ────────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                child: Column(
                  children: [

                    // ── FANTASY card (top) ──
                    Expanded(
                      child: SlideTransition(
                        position: _card1Slide,
                        child: FadeTransition(
                          opacity: _card1Fade,
                          child: _ImageCard(
                            // ↓ replace with your actual asset
                            imagePath: 'assets/images/unofantasy.png',
                            onTap: _goToFantasy,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // ── PREDICT card (bottom) ──
                    Expanded(
                      child: SlideTransition(
                        position: _card2Slide,
                        child: FadeTransition(
                          opacity: _card2Fade,
                          child: _ImageCard(
                            // ↓ replace with your actual asset
                            imagePath: 'assets/images/unopredict.png',
                            onTap: _goToPredict,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// ── Full-bleed image card with press-scale animation ──────────────
class _ImageCard extends StatefulWidget {
  const _ImageCard({
    required this.imagePath,
    required this.onTap,
  });

  final String       imagePath;
  final VoidCallback onTap;

  @override
  State<_ImageCard> createState() => _ImageCardState();
}

class _ImageCardState extends State<_ImageCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _press;
  late Animation<double>   _scale;

  @override
  void initState() {
    super.initState();
    _press = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      reverseDuration: const Duration(milliseconds: 180),
      lowerBound: 0.0,
      upperBound: 1.0,
    );
    _scale = Tween<double>(begin: 1.0, end: 0.965).animate(
      CurvedAnimation(parent: _press, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _press.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown:   (_) => _press.forward(),
      onTapUp:     (_) { _press.reverse(); widget.onTap(); },
      onTapCancel: ()  => _press.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.10),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.asset(
              widget.imagePath,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              errorBuilder: (_, __, ___) => _PlaceholderCard(),
            ),
          ),
        ),
      ),
    );
  }
}

// Shown only if the asset path is wrong / image not loaded yet
class _PlaceholderCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(18),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.image_outlined, size: 44, color: Color(0xFFCCCCCC)),
          SizedBox(height: 8),
          Text(
            'Add image asset',
            style: TextStyle(
              color: Color(0xFFAAAAAA),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}


// ─────────────────────────────────────────────────────────────────
//  MyApp  +  _AuthGate  — unchanged from your original
// ─────────────────────────────────────────────────────────────────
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

        if (state.flow == null) return const FlowSelectionScreen();

        if (state.flow == 'predict') {
          return state.loggedIn
              ? const MainNavigationPage()
              : const LoginScreen();
        }

        if (state.flow == 'fantasy') {
          return state.loggedIn
              ? const Fantasy11()
              : const LoginScreen();
        }

        return const FlowSelectionScreen();
      },
    );
  }
}

class _StartState {
  final String? flow;
  final bool    loggedIn;
  const _StartState({required this.flow, required this.loggedIn});
}