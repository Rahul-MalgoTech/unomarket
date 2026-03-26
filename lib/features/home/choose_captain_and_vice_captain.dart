import 'package:fantacy11/FantasyModel/CreateTeamModel.dart';
import 'package:fantacy11/FantasyModel/MatchDetailModel.dart';
import 'package:fantacy11/FantasyModel/MyTeamModel.dart';
import 'package:fantacy11/FantasyModel/SquadModel.dart';
import 'package:fantacy11/FantasyModel/UpcomingMatchModel.dart';
import 'package:fantacy11/FantasyRepo/CreateTeamRepo.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:fantacy11/app_config/styles.dart';
import 'package:fantacy11/features/components/custom_button.dart';
import 'package:fantacy11/features/components/line_container.dart';
import 'package:fantacy11/features/components/team_match_container.dart';
import 'package:fantacy11/features/home/contests.dart';
import 'package:fantacy11/features/home/team_preview.dart';
import 'package:fantacy11/generated/l10n.dart';
import 'package:fantacy11/predictFlow/Predict_Utils/CustomSnackBar/StatusMessage.dart';
import 'package:fantacy11/predictFlow/Reusable_Widgets/BondingNavigator.dart';
import 'package:flutter/material.dart';

class Defenders {
  final String image;
  final String name;
  final String teamName;
  final Color color;
  final String subtitle;
  final String points;
  final String credits;

  Defenders(this.image, this.name, this.teamName, this.color,
      this.subtitle, this.points, this.credits);
}

class ChooseCaptain extends StatefulWidget {
  final List<Player> selectedPlayers;
  final ApiMatchModel match;
  final MatchDetailModel? matchDetail;
  final VoidCallback? onTeamCreated;

  const ChooseCaptain({
    super.key,
    required this.selectedPlayers,
    required this.match,
    this.matchDetail,
    this.onTeamCreated,
  });

  @override
  State<ChooseCaptain> createState() => _ChooseCaptainState();
}

class _ChooseCaptainState extends State<ChooseCaptain> {
  int? _captainPid;
  int? _viceCaptainPid;

  bool get _isComplete =>
      _captainPid != null && _viceCaptainPid != null;

  int get _teamACount => widget.matchDetail != null
      ? widget.selectedPlayers
      .where((p) =>
  widget.matchDetail!.teamAbbrForPlayer(p.pid) ==
      widget.matchDetail!.teamA.shortName)
      .length
      : 0;



  int get _teamBCount => widget.selectedPlayers.length - _teamACount;

  double get _totalCredits => widget.selectedPlayers
      .fold(0.0, (sum, p) => sum + p.fantasyPlayerRating);
  final _repo = CreateTeamRepository();
  bool _isSaving = false;
  @override
  Widget build(BuildContext context) {

    var theme = Theme.of(context);
    var locale = S.of(context);

    // ── All players in one list, grouped by role ──
    final allPlayers = [
      ...widget.selectedPlayers.where((p) => p.playingRole == 'wk'),
      ...widget.selectedPlayers.where((p) => p.playingRole == 'bat'),
      ...widget.selectedPlayers.where((p) => p.playingRole == 'all'),
      ...widget.selectedPlayers.where((p) => p.playingRole == 'bowl'),
    ];

    return Stack(
      children: [
        // ── Header image background ──
        ClipRRect(
          borderRadius:
          const BorderRadius.vertical(bottom: Radius.circular(30)),
          child: Image.asset(
            'assets/img_header.png',
            height: 172,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
        ),

        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon:
              Icon(Icons.arrow_back_ios, color: iconColor, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              widget.match.timeLeft,
              style: theme.textTheme.bodyLarge!.copyWith(
                fontSize: 16,
                color: Colors.white,
              ),
            ),
            centerTitle: true,
            actions: [
              GestureDetector(
                onTap: (){
                  final captain = widget.selectedPlayers
                      .firstWhere((p) => p.pid == _captainPid);
                  final viceCaptain = widget.selectedPlayers
                      .firstWhere((p) => p.pid == _viceCaptainPid);

                  predictNavigator.newPage(context, page:  TeamPreview(
                    selectedPlayers: widget.selectedPlayers,
                    captain: captain,
                    viceCaptain: viceCaptain,
                    match: widget.match,
                    matchDetail: widget.matchDetail,
                  ));

                 },
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.white.withValues(alpha: 0.2),
                  child: Icon(Icons.remove_red_eye_rounded,
                      size: 16, color: iconColor),
                ),
              ),
              const SizedBox(width: 16),
            ],
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(
                  MediaQuery.of(context).size.height * 0.21),
              child: TeamMatchContainer(
                matchData: widget.match,
                matchDetail: widget.matchDetail,
                selectedCount: widget.selectedPlayers.length,
                totalCredits: _totalCredits,
                teamACount: _teamACount,
                teamBCount: _teamBCount,
              ),
            ),
          ),
          body: Container(
            color: Colors.white,
            child: Stack(
              children: [
                ListView(
                  padding: EdgeInsets.zero,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    // ── Header row ──
                    Container(
                      height: 50,
                      color: Colors.grey.shade300,
                      child: Row(
                        children: [
                          const SizedBox(width: 16),
                          Text(
                            'Choose Captain & VC',
                            style: theme.textTheme.bodyMedium!.copyWith(
                              fontSize: 12,
                              color: appTheme.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          Text('TYPE',
                              style: theme.textTheme.bodySmall!.copyWith(
                                  fontSize: 12, color: bgTextColor)),
                          const SizedBox(width: 16),
                          Text('POINT',
                              style: theme.textTheme.bodySmall!.copyWith(
                                  fontSize: 12, color: bgTextColor)),
                          const SizedBox(width: 12),
                          Text('CAP',
                              style: theme.textTheme.bodySmall!.copyWith(
                                  fontSize: 12, color: bgTextColor)),
                          const SizedBox(width: 12),
                          Text('V.CAP',
                              style: theme.textTheme.bodySmall!.copyWith(
                                  fontSize: 10, color: bgTextColor)),
                          const SizedBox(width: 16),
                        ],
                      ),
                    ),

                    // ── All players in single list ──
                    ListView.separated(
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: allPlayers.length,
                      separatorBuilder: (_, __) =>
                      const LineContainer(0),
                      itemBuilder: (context, index) {
                        final player = allPlayers[index];
                        final isCaptain = _captainPid == player.pid;
                        final isViceCaptain =
                            _viceCaptainPid == player.pid;
                        final abbr = widget.matchDetail
                            ?.teamAbbrForPlayer(player.pid) ??
                            '';
                        final teamColor =
                        widget.matchDetail?.teamA.shortName == abbr
                            ? Colors.blue
                            : Colors.purpleAccent;

                        return Container(
                          decoration: BoxDecoration(
                            gradient:
                            (isCaptain || isViceCaptain)
                                ? LinearGradient(colors: [
                              const Color(0xfffbeedd)
                                  .withValues(alpha: 0.4),
                              const Color(0xfffae5e7)
                                  .withValues(alpha: 0.4),
                              const Color(0xfffae5e7)
                            ])
                                : const LinearGradient(
                                colors: [
                                  Colors.white,
                                  Colors.white
                                ]),
                          ),
                          child: Row(
                            children: [
                              // ── Avatar + name ──
                              Expanded(
                                child: ListTile(
                                  leading: ClipRRect(
                                    borderRadius:
                                    BorderRadius.circular(30),
                                    child: player.thumbUrl.isNotEmpty
                                        ? Image.network(
                                      player.thumbUrl,
                                      width: 40,
                                      height: 40,
                                      errorBuilder:
                                          (_, __, ___) =>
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
                                        .copyWith(fontSize: 12,color: Colors.black),
                                  ),
                                  subtitle: RichText(
                                    text: TextSpan(
                                      text: abbr,
                                      style: theme.textTheme.bodyMedium!
                                          .copyWith(
                                          fontSize: 10,
                                          color: teamColor),
                                      children: [
                                        TextSpan(
                                          text:
                                          '  Sel by ${player.fantasyPlayerRating}%',
                                          style: theme
                                              .textTheme.bodySmall!
                                              .copyWith(
                                              color: bgTextColor,
                                              fontSize: 9),
                                        ),
                                      ],
                                    ),
                                  ),
                                  contentPadding:
                                  const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                ),
                              ),

                              // ── Role ──
                              Text(
                                player.roleLabel,
                                style: theme.textTheme.bodySmall!
                                    .copyWith(
                                    color: bgTextColor,
                                    fontSize: 10),
                              ),
                              const SizedBox(width: 8),

                              // ── Points ──
                              Text(
                                player.fantasyTotalPoints,
                                style: theme.textTheme.bodyMedium!
                                    .copyWith(color: bgTextColor),
                              ),
                              const SizedBox(width: 8),

                              // ── C button ──
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    if (_captainPid == player.pid) {
                                      _captainPid = null;
                                    } else {
                                      if (_viceCaptainPid ==
                                          player.pid) {
                                        _viceCaptainPid = null;
                                      }
                                      _captainPid = player.pid;
                                    }
                                  });
                                },
                                child: CircleAvatar(
                                  radius: 16,
                                  backgroundColor: isCaptain
                                      ? Colors.white
                                      : Colors.grey.shade300,
                                  child: Text(
                                    isCaptain ? '2x' : 'C',
                                    style: TextStyle(
                                      color: isCaptain
                                          ? Colors.black
                                          : Colors.black54,
                                      fontWeight: FontWeight.bold,
                                      fontSize: isCaptain ? 9 : 12,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),

                              // ── VC button ──
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    if (_viceCaptainPid ==
                                        player.pid) {
                                      _viceCaptainPid = null;
                                    } else {
                                      if (_captainPid == player.pid) {
                                        _captainPid = null;
                                      }
                                      _viceCaptainPid = player.pid;
                                    }
                                  });
                                },
                                child: CircleAvatar(
                                  radius: 16,
                                  backgroundColor: isViceCaptain
                                      ? Colors.white
                                      : Colors.grey.shade300,
                                  child: Text(
                                    isViceCaptain ? '1.5x' : 'VC',
                                    style: TextStyle(
                                      color: isViceCaptain
                                          ? Colors.black
                                          : Colors.black54,
                                      fontWeight: FontWeight.bold,
                                      fontSize: isViceCaptain ? 8 : 10,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                            ],
                          ),
                        );
                      },
                    ),

                    // ── Bottom padding for button ──
                    const SizedBox(height: 80),
                  ],
                ),

                // ── Save Team button ──
                if (_isComplete)
                  Positioned(
                    bottom: 20,
                    left: 0,
                    right: 0,
                    child: CustomButton(
                      isLoading: _isSaving,
                      text: 'Save Team',
                      margin: const EdgeInsets.symmetric(horizontal: 50),
                      onTap: _isSaving
                          ? null
                          : () async {
                        final captain = widget.selectedPlayers
                            .firstWhere((p) => p.pid == _captainPid);
                        final viceCaptain = widget.selectedPlayers
                            .firstWhere((p) => p.pid == _viceCaptainPid);

                        setState(() => _isSaving = true);

                        try {
                          print("dsds");
                          final request = CreateTeamRequest(
                            matchId: widget.match.matchId,
                            players: widget.selectedPlayers
                                .map((p) => p.toJson())
                                .toList(),
                            captain: _captainPid!,
                            viceCaptain: _viceCaptainPid!,
                            teamAShortName: widget.matchDetail?.teamA.shortName     // ← added
                                ?? widget.match.teamAShortName,
                            teamBShortName: widget.matchDetail?.teamB.shortName     // ← added
                                ?? widget.match.teamBShortName,
                            teamACount: _teamACount, // ← already a getter in your state
                            teamBCount: _teamBCount,
                          );

                          final result = await _repo.createTeam(request);

                          if (!mounted) return;

                          Utils.snackBar(result.message,context);
                          widget.onTeamCreated?.call();
                          // ScaffoldMessenger.of(context).showSnackBar(
                          //   SnackBar(
                          //     content: Text(result.message),
                          //     backgroundColor: Colors.green,
                          //   ),
                          // );

                          // Navigate to TeamPreview (or pop back to contests)

                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (_) => Contests(

                                match: widget.match,

                              ),
                            ),

                            // MaterialPageRoute(
                            //   builder: (_) => TeamPreview(
                            //     selectedPlayers: widget.selectedPlayers,
                            //     captain: captain,
                            //     viceCaptain: viceCaptain,
                            //     match: widget.match,
                            //     matchDetail: widget.matchDetail,
                            //   ),
                            // ),
                          );

                        } catch (e) {
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Error: ${e.toString()}'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        } finally {
                          if (mounted) setState(() => _isSaving = false);
                        }
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}