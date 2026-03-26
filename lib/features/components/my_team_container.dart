import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:fantacy11/FantasyModel/MyTeamModel.dart';
import 'package:fantacy11/FantasyModel/SquadModel.dart';
import 'package:fantacy11/FantasyModel/UpcomingMatchModel.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:fantacy11/app_config/styles.dart';
import 'package:fantacy11/features/components/player_circle_avatar.dart';
import 'package:fantacy11/features/home/team_preview.dart';
import 'package:flutter/material.dart';

class MyTeamContainer extends StatelessWidget {
  final MyTeamModel team;
  final ApiMatchModel? match;
  final VoidCallback? onRefresh; // ← Add this callback

  const MyTeamContainer({
    super.key,
    required this.team,
    this.match,
    this.onRefresh, // ← Add this
  });

  void _openTeamPreview(BuildContext context) {
    final detail = team.detail;

    if (detail == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Team details not available'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // ── Convert Player → SquadPlayer ──
    final squadPlayers = detail.players
        .map((p) => Player(
      pid: p.pid,
      title: p.title,
      shortName: p.shortName,
      logoUrl: p.logoUrl,
      thumbUrl: p.thumbUrl,
      playingRole: p.playingRole,
      fantasyPlayerRating: p.fantasyPlayerRating,
      fantasyTotalPoints: p.fantasyTotalPoints.toString(),
      battingStyle: p.battingStyle,
      bowlingStyle: p.bowlingStyle,
      nationality: p.nationality,
       teamShortName: '', playing11: false,
    ))
        .toList();

    final captain = squadPlayers.firstWhere(
          (p) => p.pid == detail.captain,
      orElse: () => squadPlayers.first,
    );
    final viceCaptain = squadPlayers.firstWhere(
          (p) => p.pid == detail.viceCaptain,
      orElse: () => squadPlayers.first,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TeamPreview(
          nav: true,
          selectedPlayers: squadPlayers,
          captain: captain,
          viceCaptain: viceCaptain,
          match: match,
          myTeam: team,
          onRefresh: onRefresh,
          // onTeamUpdated: onRefresh, // ← Pass refresh callback to TeamPreview
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    return GestureDetector(
      onTap: () => _openTeamPreview(context),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.asset(
                'assets/img_header.png',
                height: MediaQuery.of(context).size.height * 0.21,
                width: MediaQuery.of(context).size.width,
                fit: BoxFit.fill,
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              top: 0,
              bottom: 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '${team.teamName} (${team.totalPlayers})',
                        style: appTheme.textTheme.titleSmall!
                            .copyWith(fontSize: 11),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 0, vertical: 4),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.amber.shade400,
                              Colors.orange.shade600,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 2,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.stars,
                                size: 12, color: Colors.white),
                            const SizedBox(width: 4),
                            Text(
                              '${team.totalPoints} pts',
                              style: appTheme.textTheme.titleSmall!
                                  .copyWith(fontSize: 14,fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      // ── Add Refresh Button ──
                      IconButton(
                        icon: Icon(Icons.refresh, color: iconColor, size: 18),
                        onPressed: () {
                          if (onRefresh != null) {
                            onRefresh!();

                          }
                        },
                        tooltip: 'Refresh points',
                      ),
                      const SizedBox(width: 4),
                      IconButton(
                        icon: Icon(Icons.remove_red_eye, color: iconColor),
                        onPressed: () => _openTeamPreview(context),
                        tooltip: 'View team',
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Column(
                        children: [
                          Text(
                            '${team.teamSplit.teamA.count}     ${team.teamSplit.teamB.count}',
                            style: theme.textTheme.headlineSmall!
                                .copyWith(color: Colors.white),
                          ),
                          Text(
                            '${team.teamSplit.teamA.name}        ${team.teamSplit.teamB.name}',
                            style: appTheme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                      const Spacer(),
                      FadedScaleAnimation(
                        child: PlayerCircleAvatar(
                          team.captain.name,
                          'C',
                          Colors.deepPurple,
                          team.captain.image.isNotEmpty
                              ? team.captain.image
                              : 'assets/images/player.png',
                        ),
                      ),
                      const SizedBox(width: 16),
                      FadedScaleAnimation(
                        child: PlayerCircleAvatar(
                          team.viceCaptain.name,
                          'VC',
                          Colors.lightBlueAccent,
                          team.viceCaptain.image.isNotEmpty
                              ? team.viceCaptain.image
                              : 'assets/images/player.png',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            PositionedDirectional(
              start: 0,
              end: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(18),
                    bottomRight: Radius.circular(18),
                  ),
                ),
                child: Row(
                  children: [
                    const Spacer(),
                    Text('WK', style: appTheme.textTheme.titleSmall),
                    Text(' (${team.roleCount.wk})',
                        style: appTheme.textTheme.bodySmall!
                            .copyWith(color: Colors.grey)),
                    const Spacer(),
                    Text('BAT', style: appTheme.textTheme.titleSmall),
                    Text(' (${team.roleCount.bat})',
                        style: theme.textTheme.bodySmall!
                            .copyWith(color: Colors.grey)),
                    const Spacer(),
                    Text('ALL', style: appTheme.textTheme.titleSmall),
                    Text(' (${team.roleCount.all})',
                        style: theme.textTheme.bodySmall!
                            .copyWith(color: Colors.grey)),
                    const Spacer(),
                    Text('BOWL', style: appTheme.textTheme.titleSmall),
                    Text(' (${team.roleCount.bowl})',
                        style: theme.textTheme.bodySmall!
                            .copyWith(color: Colors.grey)),
                    const Spacer(),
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