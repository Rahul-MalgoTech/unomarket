import 'package:fantacy11/FantasyModel/UpcomingMatchModel.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:fantacy11/features/components/custom_scaffold.dart';
import 'package:fantacy11/features/components/leaderboard_teams.dart';
import 'package:fantacy11/features/components/signle_team_container.dart';
import 'package:fantacy11/features/components/winnings.dart';
import 'package:fantacy11/generated/l10n.dart';
import 'package:fantacy11/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../FantasyVM/LeaderboardVM.dart';




class MatchLive extends StatefulWidget {
  final ApiMatchModel? match;
  final int matchId;

  const MatchLive({super.key, this.match, required this.matchId});

  @override
  State<MatchLive> createState() => _MatchLiveState();
}

class _MatchLiveState extends State<MatchLive> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      print("dfvfdv");
      print("match: ${widget.matchId}");

      context.read<LeaderboardViewModel>()
          .fetchLeaderboard(widget.matchId);
    });
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var locale = S.of(context);

    return CustomScaffold(
      pageTitle: widget.match?.timeLeft ?? locale.matchLive,
      tabBarItems: [
        Tab(text: locale.winnings.toUpperCase()),
        Tab(text: locale.leaderboard.toUpperCase()),
      ],
      tabBarChild: widget.match != null
          ? SingleTeamContainer(
        matchData: widget.match,
        showScore: true,
      )
          : SingleTeamContainer(
        text: '10:37 mins',
        match: theme.textTheme.bodySmall!
            .copyWith(color: iconColor, fontSize: 10),
        showScore: true,
      ),
      tabBarViewItems: [
        const RanksAndWinnings(),

        // ✅ This will now work
        LeaderboardComponent(
          onTap: () =>
              Navigator.pushNamed(context, PageRoutes.matchCompleted),
        ),
      ],
    );
  }
}
