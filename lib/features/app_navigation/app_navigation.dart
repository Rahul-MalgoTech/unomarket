import 'package:fantacy11/ChoiceScreen/ChoiceScreen.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:fantacy11/features/account/ui/account.dart';
import 'package:fantacy11/features/home/home.dart';
import 'package:fantacy11/features/my_matches/my_matches.dart';
import 'package:fantacy11/features/wallet/wallet.dart';
import 'package:fantacy11/generated/l10n.dart';
import 'package:fantacy11/predictFlow/Reusable_Widgets/BondingNavigator.dart';
import 'package:flutter/material.dart';

class AppNavigation extends StatefulWidget {
  const AppNavigation({super.key});

  @override
  AppNavigationState createState() => AppNavigationState();
}

class AppNavigationState extends State<AppNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _children = [
    const Home(),
    const MyMatches(),
    const Wallet(),
    const Account(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _buildIcon(IconData icon, int index) {
    final bool isSelected = _selectedIndex == index;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFE84F1C) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        icon,
        color: isSelected ? Colors.white : Colors.grey,
        size: 22,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var s = S.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: _children[_selectedIndex],

      // ✅ floatingActionButton for center U button
      floatingActionButton: GestureDetector(
        onTap: (){
predictNavigator.newPage(context, page: FlowSelectionScreen());
        },
        child: Container(

          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black,
            border: Border.all(
              color: const Color(0xFFE84F1C),
              width: 3,
            ),
            // boxShadow: [
            //   BoxShadow(
            //     color: const Color(0xFFE84F1C).withOpacity(0.4),
            //     blurRadius: 10,
            //     spreadRadius: 2,
            //   ),
            // ],
          ),
          child:  Center(
            child: Image.asset("assets/images/ulogo.png",height: 30,)
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: Colors.white,
        ),
        child: BottomAppBar(
          color: const Color(0xFFebebeb),
          shape: const CircularNotchedRectangle(), // ✅ notch for FAB
          notchMargin: 6,
          child: SizedBox(
            height: 60,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // ── Left 2 items ──
                _navItem(Icons.sports_soccer, s.home, 0),
                _navItem(Icons.emoji_events_outlined, s.myMatches, 1),

                // ── Center gap for FAB ──
                const SizedBox(width: 60),

                // ── Right 2 items ──
                _navItem(Icons.account_balance_wallet_outlined, s.wallet, 2),
                _navItem(Icons.person_outline, s.account, 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            width: 44,
            height: 36,
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFFE84F1C)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: isSelected ? Colors.white : Colors.grey,
              size: 22,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isSelected
                  ? const Color(0xFFE84F1C)
                  : Colors.grey,
              fontWeight: isSelected
                  ? FontWeight.w600
                  : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}