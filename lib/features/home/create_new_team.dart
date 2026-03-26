import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:fantacy11/FantasyModel/MatchDetailModel.dart';
import 'package:fantacy11/FantasyModel/MyTeamModel.dart';
import 'package:fantacy11/FantasyModel/UpcomingMatchModel.dart';
import 'package:fantacy11/FantasyVM/MatchDetailVM.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:fantacy11/features/components/custom_button.dart';
import 'package:fantacy11/features/components/custom_scaffold.dart';
import 'package:fantacy11/features/components/line_container.dart';
import 'package:fantacy11/features/components/team_match_container.dart';
import 'package:fantacy11/features/home/choose_captain_and_vice_captain.dart';
import 'package:fantacy11/features/home/team_preview.dart';
import 'package:fantacy11/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CreateNewTeam extends StatefulWidget {
  final ApiMatchModel match;
  final VoidCallback? onTeamCreated;

  const CreateNewTeam({
    super.key,
    required this.match,
    this.onTeamCreated,
  });

  @override
  CreateNewTeamState createState() => CreateNewTeamState();
}

class CreateNewTeamState extends State<CreateNewTeam> {
  late final MatchDetailViewModel _vm;
  final List<Player> _selectedPlayers = [];
  static const int _maxPlayers = 11;
  static const int _maxPerTeam = 7;

  @override
  void initState() {
    super.initState();
    _vm = MatchDetailViewModel();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _vm.fetchMatchById(widget.match.matchId);
    });
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  bool get _canAdd => _selectedPlayers.length < _maxPlayers;
  bool get _isComplete => _selectedPlayers.length == _maxPlayers;

  bool _isAdded(Player p) => _selectedPlayers.any((s) => s.pid == p.pid);

  int _teamCount(MatchDetailModel? match, bool isTeamA) {
    if (match == null) return 0;
    return _selectedPlayers.where((p) {
      final abbr = match.teamAbbrForPlayer(p.pid);
      return isTeamA
          ? abbr == match.teamA.shortName
          : abbr == match.teamB.shortName;
    }).length;
  }

  bool _canAddFromTeam(MatchDetailModel? match, Player player) {
    if (match == null) return true;
    final abbr = match.teamAbbrForPlayer(player.pid);
    final isTeamA = abbr == match.teamA.shortName;
    return _teamCount(match, isTeamA) < _maxPerTeam;
  }

  double get _totalCredits => _selectedPlayers.fold(
      0.0, (sum, p) => sum + p.fantasyPlayerRating);

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var locale = S.of(context);

    return ChangeNotifierProvider.value(
      value: _vm,
      child: Consumer<MatchDetailViewModel>(
        builder: (context, vm, _) {
          final match = vm.match;

          return CustomScaffold(
            pageTitle: widget.match.timeLeft,
            actions: [
              CircleAvatar(
                radius: 16,
                backgroundColor: Colors.white.withValues(alpha: 0.2),
                child: IconButton(
                  icon: Icon(Icons.remove_red_eye_rounded,
                      size: 16, color: iconColor),
                  onPressed: _isComplete
                      ? () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TeamPreview(
                        selectedPlayers: _selectedPlayers,
                        match: widget.match,
                        matchDetail: match,
                        myTeam: null,
                      ),
                    ),
                  )
                      : () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Select 11 players to preview'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 16),
            ],
            tabBarItems: [
              Tab(text: 'WK (${match?.wicketKeepers.length ?? 0})'),
              Tab(text: 'BAT (${match?.batsmen.length ?? 0})'),
              Tab(text: 'ALL (${match?.allRounders.length ?? 0})'),
              Tab(text: 'BOWL (${match?.bowlers.length ?? 0})'),
            ],
            tabBarChild: TeamMatchContainer(
              matchData: widget.match,
              matchDetail: match,
              selectedCount: _selectedPlayers.length,
              totalCredits: _totalCredits,
              teamACount: _teamCount(match, true),
              teamBCount: _teamCount(match, false),
            ),
            tabBarViewItems: vm.isLoading
                ? List.generate(
                4,
                    (_) => const Center(
                  child: CircularProgressIndicator(),
                ))
                : vm.hasError
                ? List.generate(
                4,
                    (_) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(vm.errorMessage),
                      TextButton(
                        onPressed: () => _vm.fetchMatchById(
                            widget.match.matchId),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ))
                : [
              _buildPlayerList(
                  match?.wicketKeepers ?? [], match, theme, locale),
              _buildPlayerList(
                  match?.batsmen ?? [], match, theme, locale),
              _buildPlayerList(
                  match?.allRounders ?? [], match, theme, locale),
              _buildPlayerList(
                  match?.bowlers ?? [], match, theme, locale),
            ],
            tabBarHeight: MediaQuery.of(context).size.height * 0.25,
          );
        },
      ),
    );
  }

  Widget _buildPlayerList(
      List<Player> players,
      MatchDetailModel? matchDetail,
      ThemeData theme,
      S locale,
      ) {
    return Stack(
      children: [
        ListView(
          padding: EdgeInsets.zero,
          physics: const BouncingScrollPhysics(),
          children: [
            // ── Header row ──
            Container(
              color: Colors.grey.shade300,
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  Text(locale.select,
                      style: theme.textTheme.bodyMedium!
                          .copyWith(fontSize: 10, color: Colors.black)),
                  const Spacer(),
                  Text(locale.selBy.toUpperCase(),
                      style: theme.textTheme.bodySmall!.copyWith(
                          fontSize: 10, color: bgTextColor)),
                  const Spacer(),
                  Text(locale.point.toUpperCase(),
                      style: theme.textTheme.bodySmall!.copyWith(
                          fontSize: 10, color: bgTextColor)),
                  const Spacer(),
                  Text(locale.credit.toUpperCase(),
                      style: theme.textTheme.bodySmall!.copyWith(
                          fontSize: 10, color: bgTextColor)),
                  const SizedBox(width: 20),
                  IconButton(
                    icon: Icon(Icons.filter_list,
                        size: 16, color: Colors.black),
                    onPressed: () {},
                  ),
                  const SizedBox(width: 20),
                ],
              ),
            ),

            // ── Player rows ──
            ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemCount: players.length,
              itemBuilder: (context, index) {
                final player = players[index];
                final isAdded = _isAdded(player);
                final abbr = matchDetail?.teamAbbrForPlayer(player.pid) ?? '';
                final teamColor = _teamColor(abbr, matchDetail);

                return Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        gradient: isAdded
                            ? LinearGradient(colors: [
                          const Color(0xfffbeedd)
                              .withValues(alpha: 0.4),
                          const Color(0xfffae5e7)
                              .withValues(alpha: 0.4),
                          const Color(0xfffae5e7)
                        ])
                            : const LinearGradient(
                            colors: [Colors.white, Colors.white]),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(30),
                                child: player.thumbUrl.isNotEmpty
                                    ? Image.network(
                                  player.thumbUrl,
                                  width: 40,
                                  height: 40,
                                  errorBuilder: (_, __, ___) =>
                                      Image.asset(
                                        'assets/Players/player1.png',
                                        scale: 1.5,
                                      ),
                                )
                                    : Image.asset(
                                  'assets/Players/player1.png',
                                  scale: 1.5,
                                ),
                              ),
                              title: Text(
                                player.shortName,
                                style: theme.textTheme.bodyMedium!
                                    .copyWith(fontSize: 12, color: Colors.black),
                              ),
                              subtitle: RichText(
                                text: TextSpan(
                                  text: abbr,
                                  style: theme.textTheme.bodyMedium!.copyWith(
                                      fontSize: 10, color: teamColor),
                                  children: [
                                    TextSpan(
                                      text:
                                      '  Sel by ${player.fantasyPlayerRating}%',
                                      style: theme.textTheme.bodySmall!.copyWith(
                                          color: bgTextColor, fontSize: 9),
                                    ),
                                  ],
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              onTap: () {
                                showModalBottomSheet(
                                  backgroundColor: bgColor,
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(24),
                                      topLeft: Radius.circular(24),
                                    ),
                                  ),
                                  context: context,
                                  builder: (context) => PlayerInfo(
                                    player: player,
                                    abbr: abbr,
                                    teamColor: teamColor,
                                    theme: theme,
                                    playerPerformance: true,
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            player.fantasyTotalPoints.toString(),
                            style: theme.textTheme.bodyMedium!
                                .copyWith(color: bgTextColor),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            player.fantasyPlayerRating.toStringAsFixed(1),
                            style: theme.textTheme.bodyMedium!
                                .copyWith(color: Colors.black),
                          ),
                          const SizedBox(width: 10),
                          IconButton(
                            icon: Icon(
                              isAdded
                                  ? Icons.remove_circle_outline
                                  : Icons.add_circle_outline,
                              color: const Color(0xff2F5813),
                            ),
                            onPressed: () {
                              setState(() {
                                if (isAdded) {
                                  _selectedPlayers.removeWhere(
                                          (s) => s.pid == player.pid);
                                } else {
                                  if (!_canAdd) {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                            'Maximum 11 players allowed'),
                                        duration: Duration(seconds: 1),
                                      ),
                                    );
                                    return;
                                  }
                                  if (!_canAddFromTeam(matchDetail, player)) {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                            'Maximum 7 players from one team'),
                                        duration: Duration(seconds: 1),
                                      ),
                                    );
                                    return;
                                  }
                                  _selectedPlayers.add(player);
                                }
                              });
                            },
                          ),
                          const SizedBox(width: 10),
                        ],
                      ),
                    ),
                    const LineContainer(0),
                  ],
                );
              },
            ),
          ],
        ),

        // ── Continue button ──
        if (_isComplete)
          PositionedDirectional(
            start: 0,
            end: 0,
            bottom: 20,
            child: CustomButton(
              text: locale.continueText,
              margin: const EdgeInsets.symmetric(horizontal: 50),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChooseCaptain(
                    selectedPlayers: _selectedPlayers,
                    match: widget.match,
                    matchDetail: _vm.match,
                    onTeamCreated: widget.onTeamCreated,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Color _teamColor(String abbr, MatchDetailModel? match) {
    if (match == null) return Colors.blue;
    return match.teamA.shortName == abbr ? Colors.blue : Colors.purpleAccent;
  }
}

// ── PlayerInfo bottom sheet ──
class PlayerInfo extends StatelessWidget {
  final Player player;
  final String abbr;
  final Color teamColor;
  final ThemeData theme;
  final bool playerPerformance;

  const PlayerInfo({
    super.key,
    required this.player,
    required this.abbr,
    required this.teamColor,
    required this.theme,
    this.playerPerformance = false,
  });

  @override
  Widget build(BuildContext context) {
    var locale = S.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(24),
          topLeft: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const SizedBox(width: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: player.thumbUrl.isNotEmpty
                    ? Image.network(
                  player.thumbUrl,
                  width: 60,
                  height: 60,
                  errorBuilder: (_, __, ___) => Image.asset(
                    'assets/Players/player7.png',
                    scale: 1.5,
                  ),
                )
                    : Image.asset(
                  'assets/Players/player7.png',
                  scale: 1.5,
                ),
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(player.shortName,
                      style: theme.textTheme.bodyMedium),
                  RichText(
                    text: TextSpan(
                      text: '$abbr | ',
                      style: theme.textTheme.bodySmall!.copyWith(
                        color: teamColor,
                        fontSize: 10,
                      ),
                      children: [
                        TextSpan(
                          text: '${player.roleLabel}\n',
                          style: theme.textTheme.bodySmall!.copyWith(
                            color: bgTextColor,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${locale.point.toUpperCase()}     ${locale.credit.toUpperCase()}',
                    style: theme.textTheme.bodySmall!
                        .copyWith(color: bgTextColor, fontSize: 10),
                  ),
                  Text(
                    '${player.fantasyTotalPoints}     ${player.fantasyPlayerRating.toStringAsFixed(1)}',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 10),
                ],
              ),
              const Spacer(),
              if (playerPerformance)
                Container(
                  padding: const EdgeInsets.symmetric(
                      vertical: 8, horizontal: 16),
                  decoration: BoxDecoration(
                    color: bgTextColor,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Text(
                    locale.add,
                    style: theme.textTheme.headlineSmall!.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              const SizedBox(width: 16),
            ],
          ),
          const SizedBox(height: 12),
          if (player.battingStyle.isNotEmpty)
            _infoRow('Batting', player.battingStyle, theme),
          if (player.bowlingStyle.isNotEmpty)
            _infoRow('Bowling', player.bowlingStyle, theme),
          _infoRow('Nationality', player.nationality, theme),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text('$label: ',
              style: theme.textTheme.bodySmall!
                  .copyWith(color: bgTextColor, fontSize: 11)),
          Expanded(
            child: Text(value,
                style: theme.textTheme.bodySmall!.copyWith(fontSize: 11)),
          ),
        ],
      ),
    );
  }
}