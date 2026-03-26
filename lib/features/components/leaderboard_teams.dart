import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:fantacy11/generated/l10n.dart';
import 'package:fantacy11/routes/routes.dart';
import 'package:flutter/material.dart';

import 'package:fantacy11/FantasyVM/LeaderboardVM.dart';

import 'package:provider/provider.dart';
import 'line_container.dart';



class LeaderboardTeams {
  final String image;
  final String name;
  final String subtitle;
  final String points;
  final String rank;

  LeaderboardTeams(
      this.image, this.name, this.subtitle, this.points, this.rank);
}



class LeaderboardComponent extends StatelessWidget {
  final Function? onTap;
  final Text? subtitle;

  const LeaderboardComponent({super.key, this.onTap, this.subtitle});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var locale = S.of(context);

    return Consumer<LeaderboardViewModel>(
      builder: (context, vm, _) {
        if (vm.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (vm.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(vm.errorMessage,
                    style: const TextStyle(color: Colors.black)),
                TextButton(
                  onPressed: () {},
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (vm.entries.isEmpty) {
          return const Center(
            child: Text('No leaderboard data',
                style: TextStyle(color: Colors.black)),
          );
        }

        return FadedSlideAnimation(
          beginOffset: const Offset(0, 2),
          endOffset: const Offset(0, 0),
          slideCurve: Curves.linearToEaseOut,
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 16),
            children: [
              // ── Header row ──
              Row(
                children: [
                  const SizedBox(width: 20),
                  Text(
                    ' ${locale.allTeams} (${vm.count})'.toUpperCase(),
                    style: theme.textTheme.bodyMedium!.copyWith(
                      color: bgTextColor,
                      fontSize: 10,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    locale.points.toUpperCase(),
                    style: theme.textTheme.bodyMedium!.copyWith(
                      color: bgTextColor,
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(width: 50),
                  Text(
                    '#${locale.rank.toUpperCase()}',
                    style: theme.textTheme.bodyMedium!.copyWith(
                      color: bgTextColor,
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(width: 20),
                ],
              ),
              const LineContainer(8),

              // ── Entries list ──
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: vm.entries.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final entry = vm.entries[index];
                  return Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: ListTile(
                              onTap: onTap as void Function()? ??
                                      () => Navigator.pushNamed(
                                      context, PageRoutes.profile),
                              leading: FadedScaleAnimation(
                                child: CircleAvatar(
                                  radius: 20,
                                  backgroundColor:
                                  _rankColor(entry.rank),
                                  child: Text(
                                    entry.teamID.length > 4
                                        ? entry.teamID
                                        .substring(0, 4)
                                        : entry.teamID,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              title: Text(
                                'Team ${entry.teamID}',
                                style:
                                theme.textTheme.titleLarge!.copyWith(
                                  color: Colors.black,
                                  fontSize: 12,
                                ),
                              ),
                              subtitle: subtitle ??
                                  Text(
                                    'ID: ${entry.userId}',
                                    style: theme.textTheme.titleLarge!
                                        .copyWith(
                                      fontSize: 10,
                                      color: Colors.black54,
                                    ),
                                  ),
                            ),
                          ),

                          // ── Points ──
                          Text(
                            '${entry.totalMatchPoints}',
                            style: theme.textTheme.bodyMedium!.copyWith(
                              fontSize: 12,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 55),

                          // ── Rank ──
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _rankColor(entry.rank),
                            ),
                            child: Center(
                              child: Text(
                                '${entry.rank}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                        ],
                      ),
                      const LineContainer(3),
                    ],
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // ── Rank color ──
  Color _rankColor(int rank) {
    switch (rank) {
      case 1:
        return Colors.amber.shade600;
      case 2:
        return Colors.blueGrey.shade400;
      case 3:
        return Colors.brown.shade400;
      default:
        return Colors.grey.shade500;
    }
  }
}
