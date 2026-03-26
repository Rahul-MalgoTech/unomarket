import 'package:fantacy11/ChoiceScreen/ChoiceScreen.dart';
import 'package:fantacy11/predictFlow/PredictScreens/HomeScreens/HomeView.dart';
import 'package:fantacy11/predictFlow/PredictScreens/ProfileScreens/profileView.dart';
import 'package:fantacy11/predictFlow/PredictScreens/ProtfolioScreens/portfolioView.dart';
import 'package:fantacy11/predictFlow/PredictScreens/RankingScreens/RankingView.dart';
import 'package:fantacy11/predictFlow/PredictScreens/ReferralScreens/RefferalView.dart';
import 'package:fantacy11/predictFlow/Reusable_Widgets/AppText_Theme/AppText_Theme.dart';
import 'package:fantacy11/predictFlow/Reusable_Widgets/BondingNavigator.dart';
import 'package:flutter/material.dart';



class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {

  int selectedIndex = 0;

  final pages = [
    const HomeScreen(),
    const RankingScreen(),
    const ReferEarnScreen(),
    const PortfolioScreen(),

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: pages[selectedIndex],

      // ✅ floatingActionButton for center U button
      floatingActionButton: GestureDetector(
        onTap: (){
          predictNavigator.newPage(context, page: FlowSelectionScreen());
        },
        child: Container(

          width: 50,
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


      bottomNavigationBar: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: SafeArea(
          child: Container(
            height: 70,
            decoration:  BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [

                bottomItem(0,"assets/images/predicthome.png","Explore"),
                bottomItem(1,"assets/images/rank.png","Ranking"),
                bottomItem(2,"assets/images/refer.png","Referral"),
                bottomItem(3,"assets/images/port.png","Portfolio"),


              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget bottomItem(int index, String icon, String title) {
    bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFE84F1C) : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Image.asset(
                icon,
                height: 22,
                width: 22,
                color: isSelected ? Colors.white : Colors.grey,
              ),
            ),
          ),

          const SizedBox(height: 5),

          AppText(
            title,
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isSelected ? const Color(0xFFE84F1C) : Colors.grey,
          ),
        ],
      ),
    );
  }
}