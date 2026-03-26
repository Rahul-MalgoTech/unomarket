import 'dart:ui';
import 'package:fantacy11/FantasyModel/MatchDetailModel.dart';
import 'package:fantacy11/FantasyModel/MyTeamModel.dart';
import 'package:fantacy11/FantasyModel/UpcomingMatchModel.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:flutter/material.dart';

class TeamPreview extends StatefulWidget {
  final bool nav;
  final List<Player>? selectedPlayers;
  final Player? captain;
  final Player? viceCaptain;
  final ApiMatchModel? match;
  final MatchDetailModel? matchDetail;
  final MyTeamModel? myTeam;
  final VoidCallback? onRefresh;

  const TeamPreview({
    super.key,
    this.selectedPlayers,
    this.captain,
    this.viceCaptain,
    this.match,
    this.matchDetail,
    this.myTeam,
    this.nav = false,
    this.onRefresh,
  });

  @override
  State<TeamPreview> createState() => _TeamPreviewState();
}

class _TeamPreviewState extends State<TeamPreview> {
  bool _isRefreshing = false;

  Future<void> _handleRefresh() async {
    setState(() => _isRefreshing = true);
    widget.onRefresh?.call();
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) setState(() => _isRefreshing = false);
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    final totalpoints = widget.myTeam?.totalPoints ?? 0;

    final isLive = widget.myTeam?.matchStatus??0;
    print("$isLive");


    final teamAShort = widget.myTeam?.detail?.teamAShortName
        ?? widget.myTeam?.teamSplit.teamA.name
        ?? widget.matchDetail?.teamA.shortName
        ?? widget.match?.teamAShortName
        ?? 'TEAM A';
    final teamBShort = widget.myTeam?.detail?.teamBShortName
        ?? widget.myTeam?.teamSplit.teamB.name
        ?? widget.matchDetail?.teamB.shortName
        ?? widget.match?.teamBShortName
        ?? 'TEAM B';
    final teamACount = widget.myTeam?.detail?.teamACount
        ?? widget.myTeam?.teamSplit.teamA.count
        ?? (widget.matchDetail != null
            ? (widget.selectedPlayers ?? [])
            .where((p) =>
        widget.matchDetail!.teamAbbrForPlayer(p.pid) ==
            widget.matchDetail!.teamA.shortName)
            .length
            : 0);
    final teamBCount = widget.myTeam?.detail?.teamBCount
        ?? widget.myTeam?.teamSplit.teamB.count
        ?? ((widget.selectedPlayers?.length ?? 0) - teamACount);
    final totalPlayers =
        widget.myTeam?.totalPlayers ?? widget.selectedPlayers?.length ?? 0;
    final teamName = widget.myTeam?.teamName ?? 'Team 1';

    // Get players from detail or selectedPlayers
    final players = widget.myTeam?.detail?.players ?? widget.selectedPlayers ?? [];

    // Filter players by role and sort by playing11 (playing first, then non-playing)
    final wk = players.where((p) => p.playingRole == 'wk').toList();
    final bat = players.where((p) => p.playingRole == 'bat').toList();
    final all = players.where((p) => p.playingRole == 'all').toList();
    final bowl = players.where((p) => p.playingRole == 'bowl').toList();

    // Sort players: playing first, then non-playing
    List<Player> sortPlayers(List<Player> players) {
      final playing = players.where((p) => p.playing11).toList();
      final nonPlaying = players.where((p) => !p.playing11).toList();
      return [...playing, ...nonPlaying];
    }

    final sortedWk = sortPlayers(wk);
    final sortedBat = sortPlayers(bat);
    final sortedAll = sortPlayers(all);
    final sortedBowl = sortPlayers(bowl);

    return Scaffold(
      backgroundColor: const Color(0xFF004520),
      body: SafeArea(
        child: Column(
          children: [
            // ── Top bar ──
            ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                child: Container(
                  color: Colors.white.withOpacity(0.2),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 10),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (widget.nav) {
                            Navigator.pop(context);
                          } else {
                            Navigator.pop(context);
                            Navigator.pop(context);
                            Navigator.pop(context);
                          }
                        },
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white54),
                          ),
                          child: const Icon(Icons.close,
                              color: Colors.white, size: 18),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            teamName,
                            style: theme.textTheme.bodyMedium!.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            totalpoints.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: _handleRefresh,
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white54),
                          ),
                          child: _isRefreshing
                              ? const Padding(
                            padding: EdgeInsets.all(8),
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                              : const Icon(Icons.refresh,
                              color: Colors.white, size: 18),
                        ),
                      ),
                      const SizedBox(width: 8),

                      isLive == 1?
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white54),
                        ),
                        child: const Icon(Icons.edit,color: Colors.white,size: 18,),
                      ):SizedBox(),
                    ],
                  ),
                ),
              ),
            ),

            // ── Team split bar ──
            Container(
              color: Colors.white.withOpacity(0.2),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Text(teamAShort,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(width: 6),
                        CircleAvatar(
                          radius: 10,
                          backgroundColor: Colors.white,
                          child: Text('$teamACount',
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Column(
                    children: [
                      const Text('Players',
                          style: TextStyle(
                              color: Colors.white70, fontSize: 11)),
                      Text('$totalPlayers / 11',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 10,
                          backgroundColor: Colors.black,
                          child: Text('$teamBCount',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 6),
                        Text(teamBShort,
                            style: const TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ── Cricket ground with positioned players ──
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset('assets/images/cricketgro.png',
                      fit: BoxFit.fill),

                  // WK row (top)
                  if (sortedWk.isNotEmpty)
                    Positioned(
                      top: 30,
                      left: 0,
                      right: 0,
                      child: _roleSection('WICKET-KEEPERS', sortedWk, theme),
                    ),

                  // BAT row
                  if (sortedBat.isNotEmpty)
                    Positioned(
                      top: sortedWk.isNotEmpty ? 160 : 80,
                      left: 0,
                      right: 0,
                      child: _roleSection('BATTERS', sortedBat, theme),
                    ),

                  // ALL row
                  if (sortedAll.isNotEmpty)
                    Positioned(
                      bottom: sortedBowl.isNotEmpty ? 200 : 80,
                      left: 0,
                      right: 0,
                      child: _roleSection('ALL-ROUNDERS', sortedAll, theme),
                    ),

                  // BOWL row (bottom)
                  if (sortedBowl.isNotEmpty)
                    Positioned(
                      bottom: 70,
                      left: 0,
                      right: 0,
                      child: _roleSection('BOWLERS', sortedBowl, theme),
                    ),
                ],
              ),
            ),

            // ── Role counts bar ──
            Container(
              color: const Color(0xFF0d0d0d),
              padding: const EdgeInsets.symmetric(
                  vertical: 12, horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _roleCount('WK',
                      widget.myTeam?.roleCount.wk ?? wk.length, theme),
                  _roleCount('BAT',
                      widget.myTeam?.roleCount.bat ?? bat.length, theme),
                  _roleCount('ALL',
                      widget.myTeam?.roleCount.all ?? all.length, theme),
                  _roleCount('BOWL',
                      widget.myTeam?.roleCount.bowl ?? bowl.length, theme),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _roleSection(
      String label, List<Player> players, ThemeData theme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: theme.textTheme.titleSmall!.copyWith(color: Colors.white),
        ),
        const SizedBox(height: 10),

        // Show all players in a single row (playing + non-playing together)
        _buildPlayerRow(players, theme),
      ],
    );
  }

  Widget _buildPlayerRow(List<Player> players, ThemeData theme) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final count = players.length;
        final cardWidth = (constraints.maxWidth / count).clamp(48.0, 80.0);
        final avatarSize = (cardWidth * 0.75).clamp(38.0, 58.0);

        if (count == 1) {
          return Center(
            child: _playerCard(players[0], theme,
                avatarSize: avatarSize, cardWidth: cardWidth),
          );
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: players
                .map((p) => _playerCard(p, theme,
                avatarSize: avatarSize, cardWidth: cardWidth))
                .toList(),
          ),
        );
      },
    );
  }

  Widget _playerCard(Player player, ThemeData theme,
      {double avatarSize = 52, double cardWidth = 60}) {
    final isCaptain = player.pid == widget.captain?.pid;
    final isViceCaptain = player.pid == widget.viceCaptain?.pid;
    final isPlaying = player.playing11;
    final badge = isCaptain ? 'C' : isViceCaptain ? 'VC' : null;
    final badgeColor = isCaptain ? Colors.red : Colors.orange;

    final maxChars = (cardWidth / 5.5).floor().clamp(6, 14);
    final displayName = player.shortName.length > maxChars
        ? '${player.shortName.substring(0, maxChars)}...'
        : player.shortName;

    // Calculate points
    double pts = 0;
    if (player.fantasyTotalPoints is num) {
      pts = (player.fantasyTotalPoints as num).toDouble();
    } else {
      pts = double.tryParse(player.fantasyTotalPoints.toString()) ?? 0;
    }

    if (isCaptain) pts *= 2;
    else if (isViceCaptain) pts *= 1.5;

    final ptsStr = pts % 1 == 0
        ? '${pts.toInt()} Pts'
        : '${pts.toStringAsFixed(1)} Pts';

    return SizedBox(
      width: cardWidth,
      child: Opacity(
        opacity: isPlaying ? 1.0 : 0.6,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                // Player Avatar Container
                player.thumbUrl.isNotEmpty
                    ? Image.network(
                  player.thumbUrl,
                  width: avatarSize,
                  height: avatarSize,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _playerAvatar(avatarSize),
                )
                    : _playerAvatar(40),

                // C/VC Badge (top-right)
                if (badge != null)
                  Positioned(
                    top: -4,
                    right: -4,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: badgeColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                      child: Text(
                        badge,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                // Red Dot for non-playing players (bottom-right)
                if (!isPlaying)
                  Positioned(
                    bottom: -2,
                    right: -2,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.close,
                          size: 6,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),

            // Name pill
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                displayName,
                style: TextStyle(
                  color: isPlaying ? Colors.white : Colors.white70,
                  fontSize: 9,
                  fontWeight: FontWeight.w500,
                  decoration: !isPlaying ? TextDecoration.lineThrough : null,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
            const SizedBox(height: 2),

            // Points
            Text(
              ptsStr,
              style: TextStyle(
                color: isPlaying ? Colors.white : Colors.white54,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                decoration: !isPlaying ? TextDecoration.lineThrough : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Player image fallback
  Widget _playerAvatar(double size) {
    return Image.asset(
      "assets/images/player.png",
      width: size,
      height: size,
      fit: BoxFit.cover,
    );
  }

  Widget _roleCount(String role, int count, ThemeData theme) {
    return RichText(
      text: TextSpan(
        text: role,
        style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 13),
        children: [
          TextSpan(
            text: ' ($count)',
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}