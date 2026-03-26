import 'package:cached_network_image/cached_network_image.dart';
import 'package:fantacy11/FantasyModel/UpcomingMatchModel.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:flutter/material.dart';

class ApiMatchCard extends StatefulWidget {
  final ApiMatchModel match;
  final VoidCallback? onTap;

  const ApiMatchCard(this.match, this.onTap, {super.key});

  @override
  State<ApiMatchCard> createState() => _ApiMatchCardState();
}

class _ApiMatchCardState extends State<ApiMatchCard> {
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.92,
        margin: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
            colors: [Color(0XFFfbeedd), Color(0XFFfae5e5), Color(0XFFfae5e5)],
          ),
        ),
        child: Column(
          children: [
            // Header row — team names + competition
            // Header row — replace the existing Padding > Row in ApiMatchCard
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.match.teamAName,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        fontSize: 10,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    flex: 2,
                    child: Text(
                      widget.match.competitionTitle,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        fontSize: 9,
                        color: Colors.black54,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      widget.match.teamBName,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        fontSize: 10,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      textAlign: TextAlign.end,
                    ),
                  ),
                ],
              ),
            ),

            // Middle row — logos + short names + time
            Row(
              children: [
                const SizedBox(width: 10),
                _teamLogo(widget.match.teamALogo),
                const SizedBox(width: 8),
                Text(
                  widget.match.teamAShortName,
                  style: theme.textTheme.headlineSmall!.copyWith(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
                const Spacer(),
                Text(
                  widget.match.timeLeft,
                  style: theme.textTheme.bodySmall!.copyWith(
                    color: Colors.red,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(
                  widget.match.teamBShortName,
                  style: theme.textTheme.headlineSmall!.copyWith(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(width: 8),
                _teamLogo(widget.match.teamBLogo),
                const SizedBox(width: 10),
              ],
            ),

            // Footer bar
            Container(
              width: MediaQuery.of(context).size.width * 0.92,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: const BorderRadius.only(
                  bottomRight: Radius.circular(18),
                  bottomLeft: Radius.circular(18),
                ),
              ),
              height: 28,
              margin: const EdgeInsets.only(top: 10),
              child: Row(
                children: [
                  Text(
                    widget.match.statusStr,
                    style: theme.textTheme.bodySmall!.copyWith(
                      color: iconColor,
                      fontSize: 10,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Lineup Announced',
                    style: theme.textTheme.bodySmall!.copyWith(
                      color: Colors.red,
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(width: 6),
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
        width: 48,
        height: 48,
        child: Icon(Icons.sports_cricket, size: 32, color: Colors.grey),
      );
    }
    return Image.network(
      url,
      width: 48,
      height: 48,
      fit: BoxFit.contain,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const SizedBox(
          width: 48,
          height: 48,
          child: Center(
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return const SizedBox(
          width: 48,
          height: 48,
          child: Icon(Icons.sports_cricket, size: 32, color: Colors.grey),
        );
      },
    );
  }
}