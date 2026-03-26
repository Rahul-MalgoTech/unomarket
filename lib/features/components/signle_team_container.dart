import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:fantacy11/FantasyModel/UpcomingMatchModel.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:fantacy11/app_config/styles.dart';
import 'package:flutter/material.dart';

class SingleTeamContainer extends StatelessWidget {
  final String? text;
  final TextStyle? match;
  final bool showScore;
  final ApiMatchModel? matchData; // ← add this

  const SingleTeamContainer({
    super.key,
    this.text,
    this.match,
    this.showScore = false,
    this.matchData, // ← add this
  });

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    // ── Use real data if provided, else fall back to static ──
    final teamAName = matchData?.teamAName ?? 'WOLVES UNITED';
    final teamBName = matchData?.teamBName ?? 'COBRA GUARDIANS';
    final teamAShort = matchData?.teamAShortName ?? 'WLS';
    final teamBShort = matchData?.teamBShortName ?? 'CBR';
    final teamALogo = matchData?.teamALogo ?? '';
    final teamBLogo = matchData?.teamBLogo ?? '';
    final centerText = text ?? (matchData?.timeLeft ?? 'VS');

    return Container(
      padding: const EdgeInsets.only(bottom: 16),
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(18),
          topLeft: Radius.circular(18),
        ),
        gradient: LinearGradient(
          colors: [Color(0XFFfbeedd), Color(0XFFfae5e5), Color(0XFFfae5e5)],
        ),
      ),
      child: Column(
        children: [
          // ── Team names row ──────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Text(
                  teamAName.toUpperCase(),
                  style: appTheme.textTheme.bodyMedium!.copyWith(fontSize: 10),
                ),
                const Spacer(),
                Text(
                  teamBName.toUpperCase(),
                  style: appTheme.textTheme.bodyMedium!.copyWith(fontSize: 10),
                ),
              ],
            ),
          ),

          // ── Logos + short names + center text ───────────────
          Row(
            children: [
              const SizedBox(width: 10),

              // Team A logo
              FadedScaleAnimation(
                child: teamALogo.isNotEmpty
                    ? Image.network(
                  teamALogo,
                  width: 48,
                  height: 48,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => Image.asset(
                    'assets/TeamLogo/Vector Smart Object-6.png',
                    scale: 2,
                  ),
                )
                    : Image.asset(
                  'assets/TeamLogo/Vector Smart Object-6.png',
                  scale: 2,
                ),
              ),

              const SizedBox(width: 10),

              Column(
                children: [
                  Text(
                    teamAShort,
                    style:appTheme.textTheme.headlineSmall!.copyWith(
                      fontSize: 14,
                    ),
                  ),
                  if (showScore)
                    Text(
                      '0',
                      style: appTheme.textTheme.headlineSmall!.copyWith(
                        fontSize: 14,
                      ),
                    ),
                ],
              ),

              const Spacer(),

              // Center VS / time
              Text(
                centerText,
                style: match ??
                    theme.textTheme.bodySmall!.copyWith(
                      color: bgTextColor,
                      fontSize: 10,
                    ),
              ),

              const Spacer(),

              Column(
                children: [
                  Text(
                    teamBShort,
                    style: appTheme.textTheme.headlineSmall!.copyWith(
                      fontSize: 14,
                    ),
                  ),
                  if (showScore)
                    Text(
                      '2',
                      style: appTheme.textTheme.headlineSmall!.copyWith(
                        fontSize: 14,
                      ),
                    ),
                ],
              ),

              const SizedBox(width: 10),

              // Team B logo
              FadedScaleAnimation(
                child: teamBLogo.isNotEmpty
                    ? Image.network(
                  teamBLogo,
                  width: 48,
                  height: 48,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => Image.asset(
                    'assets/TeamLogo/Vector Smart Object-5.png',
                    scale: 2,
                  ),
                )
                    : Image.asset(
                  'assets/TeamLogo/Vector Smart Object-5.png',
                  scale: 2,
                ),
              ),

              const SizedBox(width: 10),
            ],
          ),
        ],
      ),
    );
  }
}