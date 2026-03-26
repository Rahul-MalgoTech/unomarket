import 'package:fantacy11/FantasyModel/MyContestModel.dart';
import 'package:fantacy11/FantasyModel/UpcomingMatchModel.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:fantacy11/features/my_matches/match_live.dart';
import 'package:flutter/material.dart';

class MyContestContainer extends StatelessWidget {
  final MyContestModel? team;
  final ApiMatchModel match;

  const MyContestContainer({super.key, this.team, required this.match});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    final teamAShort  = team?.teamAShortName ?? 'WLS';
    final teamBShort  = team?.teamBShortName ?? 'CBR';
    final teamACount  = team?.teamACount ?? 5;
    final teamBCount  = team?.teamBCount ?? 6;
    final teamID      = team?.teamID ?? 'TEAM1';
    final isJoined    = team?.isJoined ?? false;
    final contestTitle   = team?.contests?.title ?? 'Mega Contest';
    final contestType    = team?.contests?.contestType ?? 'Grand League';
    final prizePool      = team?.contests?.prizePool ?? 0;
    final entryFee       = team?.contests?.entryFee ?? 0;
    final spotsFilled    = team?.contests?.spotsFilled ?? 0;
    final totalSpots     = team?.contests?.totalSpots ?? 0;
    final fillPercent    = team?.contests?.fillPercent ?? 0.0;
    final winners        = team?.contests?.winners ?? 0;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => MatchLive(match: match, matchId: team!.matchId, )),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(
              colors: [
                Color(0XFFfbeedd),
                Color(0XFFfae5e5),
                Color(0XFFfae5e5),
              ],
            ),
          ),
          child: Column(
            children: [


              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
                  color: Colors.transparent,
                ),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          contestTitle,
                          style: theme.textTheme.bodyMedium!.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: Colors.black
                          ),
                        ),
                        Text(
                          contestType,
                          style: theme.textTheme.bodySmall!.copyWith(
                            color: Colors.brown.shade400,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),


                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '₹$prizePool',
                          style: theme.textTheme.bodyMedium!.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: Colors.green.shade700,
                          ),
                        ),
                        Text(
                          'Prize Pool',
                          style: theme.textTheme.bodySmall!.copyWith(
                            color: Colors.brown.shade400,
                            fontSize: 9,

                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),


              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [


                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'Team: $teamID',
                            style: theme.textTheme.bodySmall!.copyWith(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Colors.black
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),

                        if (isJoined)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '✓ Joined',
                              style: theme.textTheme.bodySmall!.copyWith(
                                fontSize: 9,
                                color: Colors.green.shade800,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                        const Spacer(),

                        Icon(Icons.more_vert,
                            color: Colors.brown.shade400, size: 18),
                      ],
                    ),

                    const SizedBox(height: 12),


                    Row(
                      children: [
                        _teamBadge(teamAShort, teamACount, Colors.blue, theme),
                        const Spacer(),
                        Text(
                          'vs',
                          style: theme.textTheme.bodySmall!
                              .copyWith(color: Colors.brown.shade400),
                        ),
                        const Spacer(),
                        _teamBadge(teamBShort, teamBCount, Colors.purple, theme),
                      ],
                    ),

                    const SizedBox(height: 12),


                    buildGradientProgressBar(fillPercent),
                    const SizedBox(height: 6),


                    Row(
                      children: [
                        Text(
                          '$spotsFilled Joined',
                          style: theme.textTheme.bodySmall!.copyWith(
                            fontSize: 10,
                            color: Colors.brown.shade400,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '$winners Winners',
                          style: theme.textTheme.bodySmall!.copyWith(
                            fontSize: 10,
                            color: Colors.orange,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '$totalSpots Total',
                          style: theme.textTheme.bodySmall!.copyWith(
                            fontSize: 10,
                            color: Colors.brown.shade400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),


              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(18)),
                  color: Colors.white.withValues(alpha: 0.3),
                ),
                child: Row(
                  children: [


                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '₹$entryFee',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                        ),
                      ),
                    ),

                    const Spacer(),

                    Text(
                      '${(fillPercent * 100).toStringAsFixed(0)}% filled',
                      style: theme.textTheme.bodySmall!.copyWith(
                        fontSize: 10,
                        color: Colors.brown.shade400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _teamBadge(String name, int count, Color color, ThemeData theme) {
    return Row(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: color.withValues(alpha: 0.15),
          child: Text(
            name.substring(0, name.length > 2 ? 2 : name.length),
            style: TextStyle(
              color: color,
              fontSize: 9,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: theme.textTheme.bodySmall!.copyWith(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
            Text(
              '$count players',
              style: theme.textTheme.bodySmall!.copyWith(
                fontSize: 9,
                color: Colors.brown.shade400,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

Widget buildGradientProgressBar(double progress) {
  return LayoutBuilder(
    builder: (context, constraints) {
      return Stack(
        children: [


          Container(
            height: 4,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.grey.withOpacity(0.2),
            ),
          ),


          Container(
            height: 4,
            width: constraints.maxWidth * progress,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF4CAF50), // Green
                  Color(0xFFFFEB3B), // Yellow
                  Color(0xFFFF9800), // Orange
                  Color(0xFFF44336), // Red
                  Color(0xFF424242), // Dark end
                ],
              ),
            ),
          ),
        ],
      );
    },
  );
}