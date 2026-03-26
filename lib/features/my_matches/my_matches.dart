import 'package:animation_wrappers/animations/faded_slide_animation.dart';
import 'package:fantacy11/FantasyVM/UpcomingMatchVM.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:fantacy11/app_config/shimmer.dart';
import 'package:fantacy11/app_config/styles.dart';
import 'package:fantacy11/features/components/custom_scaffold.dart';
import 'package:fantacy11/features/home/contests.dart';
import 'package:fantacy11/features/match/ui/apimatchcard.dart';
import 'package:fantacy11/features/match/ui/match_list.dart';
import 'package:fantacy11/generated/l10n.dart';
import 'package:fantacy11/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyMatches extends StatefulWidget {
  const MyMatches({super.key});

  @override
  State<MyMatches> createState() => _MyMatchesState();
}

class _MyMatchesState extends State<MyMatches> {
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = context.read<MatchViewModel>();
      vm.fetchUpcoming();
      vm.fetchLive();
      vm.fetchCompleted(); // ← this was never called
    });
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var locale = S.of(context);
    return Consumer<MatchViewModel>(
        builder: (context, vm, _) {
      return RefreshIndicator(
          onRefresh: () => vm.fetchUpcoming(),
    child: CustomScaffold(
      isRoot: true,
      actions: [
        Icon(Icons.sports_soccer, color:  appTheme.primaryColor),
        GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: theme.scaffoldBackgroundColor,
                content: Row(
                  children: [
                    const Icon(Icons.info_outline, color: Colors.red),
                    const SizedBox(width: 8),
                    Text(locale.noOtherSportsAvailableContactAdmin),
                  ],
                ),
              ),
            );
          },
          child: DropdownButton<String>(
            icon: const Icon(Icons.keyboard_arrow_down),
            iconSize: 20,
            iconEnabledColor: iconColor,
            iconDisabledColor: iconColor,
            hint: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 8, 0),
              child: Text(
                locale.football,
                style: theme.textTheme.bodyMedium,
              ),
            ),
            items: const [],
            underline: const SizedBox.shrink(),
            onChanged: (value) {},
          ),
        ),
        const SizedBox(width: 16),
      ],
      pageTitle: locale.myMatches,
      tabBarItems: [

        Tab(text: locale.upcoming),
        Tab(text: locale.live),
        Tab(text: locale.completed),
      ],
      tabBarChild: const SizedBox.shrink(),
      tabBarViewItems: [

        // ── State handling ──
        if (vm.isLoading)
          const MatchListSkeleton(count: 5)
        else if (vm.hasError)
          Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Column(
                children: [
                  Text('Failed to load matches',
                      style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => vm.fetchUpcoming(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          )
        else
          FadedSlideAnimation(
            beginOffset: const Offset(0, 0.2),
            endOffset: const Offset(0, 0),
            slideCurve: Curves.linearToEaseOut,
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: vm.upcomingMatches.length,
              itemBuilder: (context, index) {
                return ApiMatchCard(
                  vm.upcomingMatches[index],

                      () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) =>  Contests(match: vm.upcomingMatches[index],)),
                  ),
                );
              },
            ),
          ),

        //live matches
        if (vm.isLoading)
          const MatchListSkeleton(count: 5)
        else if (vm.hasError)
          Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Column(
                children: [
                  Text('Failed to load matches',
                      style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => vm.fetchUpcoming(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          )
        else
          FadedSlideAnimation(
            beginOffset: const Offset(0, 0.2),
            endOffset: const Offset(0, 0),
            slideCurve: Curves.linearToEaseOut,
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: vm.liveMatches.length,
              itemBuilder: (context, index) {
                return ApiMatchCard(
                  vm.liveMatches[index],

                      () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) =>  Contests(match: vm.liveMatches[index],)),
                  ),
                );
              },
            ),
          ),


        //complete match list
        if (vm.isLoading)
          const MatchListSkeleton(count: 5)
        else if (vm.hasError)
          Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Column(
                children: [
                  Text('Failed to load matches',
                      style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => vm.fetchCompleted(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          )
        else
          FadedSlideAnimation(
            beginOffset: const Offset(0, 0.2),
            endOffset: const Offset(0, 0),
            slideCurve: Curves.linearToEaseOut,
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: vm.completedMatches.length,
              itemBuilder: (context, index) {
                return ApiMatchCard(
                  vm.completedMatches[index],

                      () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) =>  Contests(match: vm.completedMatches[index],)),
                  ),
                );
              },
            ),
          ),
      ],
      centerTitle: false,
      tabBarHeight: 92,
      tabBarColor: Colors.transparent,
    ));
  });}
}
