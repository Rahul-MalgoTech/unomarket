import 'package:carousel_slider/carousel_slider.dart';
import 'package:fantacy11/FantasyModel/UpcomingMatchModel.dart';
import 'package:fantacy11/FantasyVM/UpcomingMatchVM.dart';
import 'package:fantacy11/features/home/contests.dart';
import 'package:fantacy11/features/match/models/match_info.dart';
import 'package:fantacy11/features/match/ui/livematchcard.dart';
import 'package:fantacy11/features/match/ui/match_card.dart';
import 'package:fantacy11/app_config/shimmer.dart';
import 'package:fantacy11/features/my_matches/match_live.dart';
import 'package:fantacy11/predictFlow/Reusable_Widgets/BondingNavigator.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MatchList extends StatelessWidget {
  final Axis axis;
  final int? itemCount;
  final String matchTime;
  final String rightText;
  final VoidCallback? onTap;

  const MatchList(this.axis, this.matchTime, this.rightText, this.onTap,
      {super.key, this.itemCount});

  factory MatchList.horizontal(String matchTime, String rightText,
      VoidCallback? onTap, {int? itemCount}) =>
      MatchList(Axis.horizontal, matchTime, rightText, onTap,
          itemCount: itemCount);

  factory MatchList.vertical(String matchTime, String rightText,
      VoidCallback? onTap, {int? itemCount}) =>
      MatchList(Axis.vertical, matchTime, rightText, onTap,
          itemCount: itemCount);

  @override
  Widget build(BuildContext context) {
    if (axis == Axis.horizontal) {
      return HorizontalMatchList(matchTime, rightText, onTap);
    } else {
      return ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: itemCount ?? MatchInfo.matches.length,
        shrinkWrap: true,
        scrollDirection: axis,
        itemBuilder: (context, index) {
          var matchInfo = MatchInfo.matches[index];
          return MatchCard(matchInfo, matchTime, rightText, onTap);
        },
      );
    }
  }
}

class HorizontalMatchList extends StatefulWidget {
  final int? itemCount;
  final String matchTime;
  final String rightText;
  final VoidCallback? onTap;

  const HorizontalMatchList(this.matchTime, this.rightText, this.onTap,
      {super.key, this.itemCount});

  @override
  HorizontalMatchListState createState() => HorizontalMatchListState();
}

class HorizontalMatchListState extends State<HorizontalMatchList> {
  int _current = 0;

  @override
  void initState() {
    super.initState();
    // Fetch live matches when carousel mounts
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MatchViewModel>().fetchLive();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MatchViewModel>(
      builder: (context, vm, _) {
        // Show shimmer while loading
        if (vm.isLiveLoading) {
          return const SizedBox(
            height: 170,
            child: MatchListSkeleton(count: 1),
          );
        }

        // Fallback to static data if API fails or empty
        final List<ApiMatchModel> liveMatches = vm.liveMatches;
        if (liveMatches.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          children: [
            CarouselSlider.builder(
              itemCount: liveMatches.length,
              itemBuilder: (context, index, pageIndex) {
                return LiveMatchCard(
                  liveMatches[index],
                      () => predictNavigator.newPage(  // ← per-item tap with index
                    context,
                    page: Contests(match: liveMatches[index]),
                          // Contests(match: vm.upcomingMatches[index],)
                  ),
                );
              },
              options: CarouselOptions(
                height: 175,
                enableInfiniteScroll: false,
                viewportFraction: 1,
                autoPlay: liveMatches.length > 1,
                onPageChanged: (index, reason) {
                  setState(() => _current = index);
                },
              ),
            ),
            // Dot indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: liveMatches.asMap().entries.map((entry) {
                return Container(
                  width: 4.0,
                  height: 4.0,
                  margin: const EdgeInsets.symmetric(
                      vertical: 8.0, horizontal: 4.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.withValues(
                        alpha: _current == entry.key ? 0.9 : 0.4),
                  ),
                );
              }).toList(),
            ),
          ],
        );
      },
    );
  }
}