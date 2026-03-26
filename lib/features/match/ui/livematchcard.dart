import 'package:fantacy11/FantasyModel/UpcomingMatchModel.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:flutter/material.dart';

class LiveMatchCard extends StatelessWidget {
  final ApiMatchModel match;
  final VoidCallback? onTap;

  const LiveMatchCard(this.match, this.onTap, {super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.92,
        margin: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
            colors: [Color(0XFFfbeedd), Color(0XFFfae5e5), Color(0XFFfae5e5)],
          ),
        ),
        child: Column(
          children: [
            // Header — team names + competition
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      match.teamAName,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        fontSize: 10,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    flex: 2,
                    child: Text(
                      match.competitionTitle,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        fontSize: 9,
                        color: Colors.black54,
                      ),
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      match.teamBName,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        fontSize: 10,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.end,
                    ),
                  ),
                ],
              ),
            ),

            // Middle — logos + scores + LIVE badge
            // Middle — logos + scores + LIVE badge
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Team A logo
                  _teamLogo(match.teamALogo),
                  const SizedBox(width: 6),

                  // Team A short name + scores
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          match.teamAShortName,
                          style: theme.textTheme.headlineSmall!.copyWith(
                            fontSize: 13,
                            color: Colors.black,
                          ),
                        ),
                        match.teamAScores.isNotEmpty?
                          Text(
                            match.teamAScores.replaceAll(' & ', '\n'),
                            style: theme.textTheme.bodySmall!.copyWith(
                              fontSize: 10,
                              color: Colors.black87,
                              fontWeight: FontWeight.bold,
                            ),
                          ):SizedBox(height: 18,),
                        match.teamAOvers.isNotEmpty?
                          Text(
                            '(${match.teamAOvers} ov)',
                            style: theme.textTheme.bodySmall!.copyWith(
                              fontSize: 9,
                              color: Colors.black54,
                            ),
                          ):SizedBox(height: 18,),
                      ],
                    ),
                  ),

                  // LIVE badge — fixed width center column
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'LIVE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Team B short name + scores
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          match.teamBShortName,
                          style: theme.textTheme.headlineSmall!.copyWith(
                            fontSize: 13,
                            color: Colors.black,
                          ),
                        ),
                        match.teamBScores.isNotEmpty?
                          Text(
                            match.teamBScores.replaceAll(' & ', '\n'),
                            style: theme.textTheme.bodySmall!.copyWith(
                              fontSize: 10,
                              color: Colors.black87,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.end,
                          ):SizedBox(height: 10,),
                        if (match.teamBOvers.isNotEmpty)
                          Text(
                            '(${match.teamBOvers} ov)',
                            style: theme.textTheme.bodySmall!.copyWith(
                              fontSize: 9,
                              color: Colors.black54,
                            ),
                            textAlign: TextAlign.end,
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 6),
                  // Team B logo
                  _teamLogo(match.teamBLogo),
                ],
              ),
            ),


            // Live note
            match.liveNote.isNotEmpty?
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 6, 12, 0),
                child: Text(
                  match.liveNote,
                  style: theme.textTheme.bodySmall!.copyWith(
                    fontSize: 9,
                    color: Colors.black54,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              ):SizedBox(height: 10,),

            // Footer bar
            Container(
              height: 28,
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: const BorderRadius.only(
                  bottomRight: Radius.circular(18),
                  bottomLeft: Radius.circular(18),
                ),
              ),
              child: Row(
                children: [
                  Text(
                    match.gameStateStr,
                    style: theme.textTheme.bodySmall!.copyWith(
                      color: iconColor,
                      fontSize: 10,
                    ),
                  ),
                  const Spacer(),
                  Icon(Icons.notifications, size: 12, color: iconColor),
                  const SizedBox(width: 6),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _teamLogo(String url) {
    if (url.isEmpty) {
      return const SizedBox(
        width: 44,
        height: 44,
        child: Icon(Icons.sports_cricket, size: 28, color: Colors.grey),
      );
    }
    return Image.network(
      url,
      width: 44,
      height: 44,
      fit: BoxFit.contain,
      loadingBuilder: (context, child, progress) =>
      progress == null ? child : const SizedBox(width: 44, height: 44),
      errorBuilder: (_, __, ___) => const SizedBox(
        width: 44,
        height: 44,
        child: Icon(Icons.sports_cricket, size: 28, color: Colors.grey),
      ),
    );
  }
}