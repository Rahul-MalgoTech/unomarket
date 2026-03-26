import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:fantacy11/FantasyModel/MatchDetailModel.dart';
import 'package:fantacy11/FantasyModel/UpcomingMatchModel.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:fantacy11/app_config/styles.dart';
import 'package:fantacy11/generated/l10n.dart';
import 'package:flutter/material.dart';

class TeamMatchContainer extends StatelessWidget {
  final Color? color;
  final ApiMatchModel? matchData;
  final MatchDetailModel? matchDetail;
  final int selectedCount;
  final double totalCredits;
  final int teamACount;
  final int teamBCount;

  const TeamMatchContainer({
    super.key,
    this.color,
    this.matchData,
    this.matchDetail,
    this.selectedCount = 0,
    this.totalCredits = 0,
    this.teamACount = 0,
    this.teamBCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var locale = S.of(context);

    final teamAName = matchDetail?.teamA.name ??
        matchData?.teamAName ??
        'WOLVES UNITED';
    final teamBName = matchDetail?.teamB.name ??
        matchData?.teamBName ??
        'COBRA GUARDIANS';
    final teamAShort = matchDetail?.teamA.shortName ??
        matchData?.teamAShortName ??
        'WLS';
    final teamBShort = matchDetail?.teamB.shortName ??
        matchData?.teamBShortName ??
        'CBR';
    final teamALogo =
        matchDetail?.teamA.logoUrl ?? matchData?.teamALogo ?? '';
    final teamBLogo =
        matchDetail?.teamB.logoUrl ?? matchData?.teamBLogo ?? '';

    final List<Color> circles = List.generate(11, (i) {
      return i < selectedCount
          ? Colors.black
          : Colors.grey.withValues(alpha: 0.3);
    });

    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(18),
          topLeft: Radius.circular(18),
        ),
        gradient: LinearGradient(
          colors: [
            Color(0XFFfbeedd),
            Color(0XFFfae5e5),
            Color(0XFFfae5e5),
          ],
        ),
      ),
      child: Column(
        children: [
          // ── Team names row ──
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    teamAName.toUpperCase(),
                    style: theme.textTheme.bodyMedium!
                        .copyWith(fontSize: 10,color: Colors.black),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  locale.maxSevenPlayers,
                  style: theme.textTheme.bodySmall!.copyWith(
                    color: bgTextColor,
                    fontSize: 10,
                  ),
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    teamBName.toUpperCase(),
                    style: theme.textTheme.bodyMedium!
                        .copyWith(fontSize: 10,color: Colors.black),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
          ),

          // ── Logos + score ──
          Row(
            children: [
              const SizedBox(width: 20),
              FadedScaleAnimation(
                child: _logo(
                    teamALogo,
                    'assets/TeamLogo/Vector Smart Object-6.png'),
              ),
              const SizedBox(width: 10),
              Text(
                teamAShort,
                style: appTheme.textTheme.headlineSmall!
                    .copyWith(fontSize: 14),
              ),
              const Spacer(),
              Text(
                '$teamACount  :  $teamBCount',
                style: theme.textTheme.bodyMedium!.copyWith(color: Colors.black),
              ),
              const Spacer(),
              Text(
                teamBShort,
                style: appTheme.textTheme.headlineSmall!
                    .copyWith(fontSize: 14),
              ),
              const SizedBox(width: 10),
              FadedScaleAnimation(
                child: _logo(
                    teamBLogo,
                    'assets/TeamLogo/Vector Smart Object-5.png'),
              ),
              const SizedBox(width: 20),
            ],
          ),

          // ── Progress circles ──
          Padding(
            padding: const EdgeInsets.only(
                left: 16.0, right: 16, top: 16, bottom: 5),
            child: Row(
              children: [
                Text(
                  '    $selectedCount/11',
                  style: theme.textTheme.bodyMedium!.copyWith(color: Colors.black),
                ),
                const Spacer(),
                SizedBox(
                  height: 20,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemCount: 11,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(3),
                        child: CircleAvatar(
                          radius: 7,
                          backgroundColor: color ?? circles[index],
                        ),
                      );
                    },
                  ),
                ),
                const Spacer(),
                Text(
                  '${totalCredits.toStringAsFixed(1)}  ',
                  style: theme.textTheme.bodyMedium!.copyWith(color: Colors.black),
                ),
              ],
            ),
          ),

          // ── Labels ──
          Padding(
            padding: const EdgeInsets.only(
                bottom: 16.0, right: 26, left: 30),
            child: Row(
              children: [
                Text('Selection',
                    style: theme.textTheme.bodySmall!
                        .copyWith(fontSize: 8)),
                const Spacer(),
                Text('Credit',
                    style: theme.textTheme.bodySmall!
                        .copyWith(fontSize: 8)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _logo(String url, String fallback) {
    if (url.isNotEmpty) {
      return Image.network(
        url,
        width: 36,
        height: 36,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) =>
            Image.asset(fallback, scale: 2.2),
      );
    }
    return Image.asset(fallback, scale: 2.2);
  }
}