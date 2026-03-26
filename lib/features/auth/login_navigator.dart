import 'package:fantacy11/features/auth/login/ui/login_page.dart';
import 'package:fantacy11/features/auth/register/ui/register_page.dart';
import 'package:fantacy11/features/auth/verification/ui/verification_page.dart';
import 'package:flutter/material.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class LoginRoutes {
  static const String loginRoot = 'login/';
  static const String registration = 'login/registration';
  static const String verification = 'login/verification';
}

class LoginNavigator extends StatelessWidget {
  const LoginNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(                           // ← modern replacement for WillPopScope
      canPop: false,                           // ← block normal pop
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        // Always exit the whole login flow when back is pressed
        Navigator.of(context).pop();           // ← pop the LoginNavigator itself
      },
      child: Navigator(
        key: GlobalKey<NavigatorState>(),      // can be local, no need for global usually
        initialRoute: LoginRoutes.loginRoot,
        onGenerateRoute: (settings) {
          Widget page;

          switch (settings.name) {
            case LoginRoutes.loginRoot:
              page = const LoginPage();
              break;
            case LoginRoutes.registration:
              page = const RegisterPage();
              break;
            case LoginRoutes.verification:
              page = VerificationPage(
                "",
                    () => Navigator.of(context).pushReplacementNamed("/app_navigation"),
              );
              break;
            default:
              page = const LoginPage();
          }

          return MaterialPageRoute(
            builder: (_) => page,
            settings: settings,
          );
        },
      ),
    );
  }
}
