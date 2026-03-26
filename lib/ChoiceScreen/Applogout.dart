// lib/predictFlow/Utils/app_logout.dart
//
// Usage — replace your current logout block with:
//   await AppLogout.perform(context);

import 'package:fantacy11/predictFlow/AuthStorage/authStorage.dart';
import 'package:fantacy11/predictFlow/PredictScreens/LoginScreens/LoginView.dart';
import 'package:fantacy11/predictFlow/ViewModel/UserVM.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppLogout {
  AppLogout._();

  /// Clears session and navigates to the shared LoginScreen.
  /// The saved flow is kept so _AuthGate knows which home to go to
  /// after the user logs back in.
  static Future<void> perform(BuildContext context) async {
    // 1. Clear auth token (keep selected_flow in SharedPreferences)
    try {
      await AuthStorage.instance.clearSession();
    } catch (_) {}

    if (!context.mounted) return;

    // 2. Clear user VM
    try {
      context.read<UserViewModel>().clearUser();
    } catch (_) {}

    if (!context.mounted) return;

    // 3. Go to shared LoginScreen — wipe the entire stack
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
    );
  }
}