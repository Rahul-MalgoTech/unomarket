import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:fantacy11/features/account/models/account_item_data.dart';
import 'package:fantacy11/features/language/language_ui.dart';
import 'package:fantacy11/generated/l10n.dart';
import 'package:fantacy11/predictFlow/AuthStorage/authStorage.dart';
import 'package:fantacy11/predictFlow/PredictScreens/LoginScreens/LoginView.dart';
import 'package:fantacy11/predictFlow/Reusable_Widgets/AppText_Theme/AppText_Theme.dart';
import 'package:fantacy11/predictFlow/Reusable_Widgets/BondingNavigator.dart';
import 'package:fantacy11/predictFlow/ViewModel/UserVM.dart';
import 'package:fantacy11/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {

  Future<void> _handleLogout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (_) => const _LogoutDialog(),
    );

    if (confirmed != true) return;
    if (!context.mounted) return;

    try {
      await AuthStorage.instance.clearSession();
      context.read<UserViewModel>().clearUser();
    } catch (_) {}

    if (!context.mounted) return;
    Navigator.of(context).pop();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var locale = S.of(context);

    List<AccountItemData> accountItems = [
      AccountItemData(
        locale.leaderboard,
        locale.knowWhereYouStand,
        Icons.person_pin_rounded,
        Colors.blue,
        PageRoutes.leaderboard,
      ),
      AccountItemData(
        locale.support,
        locale.connectUsForIssues,
        Icons.mail,
        Colors.purple,
        PageRoutes.support,
      ),
      AccountItemData(
        locale.privacyPolicy,
        locale.knowOurPrivacyPolicies,
        Icons.event_note_sharp,
        Colors.yellow,
        PageRoutes.privacyPolicy,
      ),
      AccountItemData(
        locale.changeLanguage,
        locale.setYourPreferredLanguage,
        Icons.language,
        Colors.green,
        PageRoutes.changeLanguage,
      ),
      AccountItemData(
        locale.faqs,
        locale.getYourQuestionsAnswered,
        Icons.question_answer_rounded,
        Colors.cyanAccent,
        PageRoutes.faqs,
      ),
      AccountItemData(locale.logout, "", Icons.logout, Colors.red, "/"),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          locale.account,
          style: theme.textTheme.headlineSmall!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),
      body: Consumer<UserViewModel>(
        builder: (context, userVm, _) {
          final user         = userVm.user;
          final displayName  = user?.displayName  ?? 'Guest';

          final profileImage = user?.profileImage ?? '';

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                onTap: () {
                  Navigator.pushNamed(context, PageRoutes.profile);
                },
                leading: FadedScaleAnimation(
                  child: CircleAvatar(           // ✅ dynamic avatar
                    radius: 22,
                    backgroundImage: (profileImage.isNotEmpty)
                        ? NetworkImage(profileImage) as ImageProvider
                        : const AssetImage('assets/Teams/accountTeam.png'),
                  ),
                ),
                title: Text(
                  displayName,                   // ✅ dynamic name
                  style: theme.textTheme.titleLarge!
                      .copyWith(color: Colors.black),
                ),
                subtitle: Text(
                  locale.viewProfile,
                  style: theme.textTheme.titleLarge!.copyWith(fontSize: 14),
                ),
              ),

              const SizedBox(height: 30),

              Expanded(
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).highlightColor,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, PageRoutes.level);
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 20,
                                top: 16,
                                bottom: 8,
                                right: 20,
                              ),
                              child: Row(
                                children: [
                                  FadedScaleAnimation(
                                    child: const Icon(
                                      Icons.whatshot,
                                      color: Colors.yellow,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Text(
                                    '${locale.level} 89',
                                    style: theme.textTheme.bodyMedium!
                                        .copyWith(color: Colors.black),
                                  ),
                                  const Spacer(),
                                  Text(
                                    '8,871 ${locale.points}',
                                    style: theme.textTheme.bodyMedium!
                                        .copyWith(color: Colors.black),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, PageRoutes.level);
                            },
                            child: FadedScaleAnimation(
                              child: Container(
                                margin:
                                const EdgeInsets.fromLTRB(60, 8, 16, 8),
                                width:
                                MediaQuery.of(context).size.width * 0.8,
                                height: 4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  gradient: LinearGradient(
                                    colors: [
                                      theme.primaryColor,
                                      bgTextColor
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, PageRoutes.level);
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(
                                bottom: 24.0,
                                left: 60,
                              ),
                              child: Text(
                                locale.earnOneHundred,
                                style: theme.textTheme.bodyMedium!.copyWith(
                                  color: bgTextColor,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              padding: const EdgeInsets.only(bottom: 150),
                              itemCount: accountItems.length,
                              itemBuilder: (context, index) {
                                return ListTile(
                                  leading: FadedScaleAnimation(
                                    child: Icon(
                                      accountItems[index].icon,
                                      color: accountItems[index].color,
                                    ),
                                  ),
                                  title: Text(
                                    accountItems[index].title,
                                    style: theme.textTheme.bodyLarge!
                                        .copyWith(color: Colors.black),
                                  ),
                                  subtitle: Text(
                                    accountItems[index].subtitle,
                                    style: theme.textTheme.bodyMedium!
                                        .copyWith(
                                      color: bgTextColor,
                                      fontSize: 12,
                                    ),
                                  ),
                                  onTap: () {

                                      _handleLogout(context);

                                  },
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 6),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ── Logout Dialog ─────────────────────────────────────────────────────────────
class _LogoutDialog extends StatelessWidget {
  const _LogoutDialog();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: theme.dividerColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.logout_rounded,
                  color: Colors.red, size: 28),
            ),
            const SizedBox(height: 16),
            AppText("Logout", fontSize: 18, fontWeight: FontWeight.w700),
            const SizedBox(height: 8),
            AppText(
              "Are you sure you want to logout\nfrom your account?",
              fontSize: 14,
              color: Colors.grey,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(false),
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: theme.primaryColorDark,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: theme.dividerColor),
                      ),
                      alignment: Alignment.center,
                      child: AppText("Cancel",
                          fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(true),
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.red.withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: AppText("Logout",
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}