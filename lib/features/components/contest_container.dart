import 'package:fantacy11/FantasyVM/MyTeamVM.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:fantacy11/app_config/styles.dart';
import 'package:fantacy11/features/home/confirmationPopUP.dart';
import 'package:fantacy11/features/my_matches/winnings.dart';
import 'package:fantacy11/generated/l10n.dart';
import 'package:fantacy11/predictFlow/Reusable_Widgets/BondingNavigator.dart';
import 'package:fantacy11/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ContestModel {
  final int matchId;
  final String entryType;
  final String winner;
  final String amount;
  final String? spotsFilled;
  final String? spotsLeft;
  final Color color1;
  final Color color2;
  final Color color3;
  final Color color4;
  final String entryTicket;
  final bool myTeam;
  final EdgeInsets? margin;
  final BorderRadius? radius;
  final String contestTitle;       // ← add
  final String contestType;
  final VoidCallback? onJoined;

  ContestModel({

    required this.matchId,
    required this.entryType,
    required this.winner,
    required this.amount,
    this.spotsFilled,
    this.spotsLeft,
    required this.color1,
    required this.color2,
    required this.color3,
    required this.color4,
    required this.entryTicket,
    this.myTeam = false,
    this.margin,
    this.radius,
    this.contestTitle = 'Contest',    // ← add
    this.contestType = 'Grand League',
    this.onJoined,
  });
}

class ContestContainer extends StatelessWidget {
  final ContestModel contestModel;

  const ContestContainer(this.contestModel, {super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var s = S.of(context);

    return GestureDetector(
      onTap: () {
        predictNavigator.newPage(context, page: Winnings());
        // Navigator.pushNamed(context, PageRoutes.winnings);
      },
      child: Container(
        margin: contestModel.margin ??
            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0XFFfbeedd), Color(0XFFfae5e5), Color(0XFFfae5e5)],
          ),
          borderRadius: contestModel.radius ?? BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 12.0, right: 12, top: 12),
              child: Row(
                children: [
                  Text(
                    s.prizePool,
                    style: theme.textTheme.bodyMedium!.copyWith(
                      fontSize: 10,
                      color: bgTextColor,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    contestModel.entryType,
                    style: theme.textTheme.bodyMedium!.copyWith(
                      fontSize: 10,
                      color: bgTextColor,
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                ],
              ),
            ),
            Row(
              children: [
                const SizedBox(
                  width: 16,
                ),
                Text(
                  contestModel.amount,
                  style: appTheme.textTheme.headlineSmall!
                      .copyWith(fontSize: 14),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Text(
                    contestModel.winner,
                    style: theme.textTheme.bodySmall!
                        .copyWith(color: bgTextColor, fontSize: 10),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // Spacer(),
                GestureDetector(
                  // Inside ContestContainer, on the join/entry button onTap:
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => ChangeNotifierProvider(
                        create: (_) => MyTeamViewModel()
                          ..fetchMyTeams(contestModel.matchId),
                        child: SelectTeamSheet(
                          contestModel: contestModel, // ← pass full model
                          matchId: contestModel.matchId,
                          onJoined: contestModel.onJoined,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: appTheme.primaryColor,
                    ),
                    padding:
                        const EdgeInsets.symmetric(vertical: 4, horizontal: 20),
                    margin: const EdgeInsets.all(8),
                    child: Text(
                      contestModel.entryTicket,
                      style: theme.textTheme.bodyMedium!.copyWith(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              width: double.infinity,
              height: 4,
              decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    contestModel.color1,
                    contestModel.color2,
                    contestModel.color3,
                    contestModel.color4,
                  ]),
                  borderRadius: BorderRadius.circular(24)),
            ),
            Row(
              children: [
                const SizedBox(
                  width: 20,
                ),
                Text(
                  '${contestModel.spotsFilled!} ${s.spots}',
                  style: theme.textTheme.bodySmall!.copyWith(
                    color: bgTextColor,
                    fontSize: 10,
                  ),
                ),
                const Spacer(),
                Text(
                  '${contestModel.spotsLeft!} ${s.spotsLeft}',
                  style: theme.textTheme.bodySmall!.copyWith(
                    color: Colors.black,
                    fontSize: 10,
                  ),
                ),
                const SizedBox(
                  width: 16,
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            contestModel.myTeam == true
                ? Container(
                    width: MediaQuery.of(context).size.width * 0.92,
                    padding: const EdgeInsets.only(
                        left: 10, top: 4, bottom: 4, right: 10),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: const BorderRadius.only(
                          bottomRight: Radius.circular(18),
                          bottomLeft: Radius.circular(18)),
                    ),
                    height: 24,
                    margin: const EdgeInsets.only(top: 10),
                    child: Row(
                      children: [
                        const SizedBox(
                          width: 10,
                        ),
                        Text(
                          s.joinedWithTwoTeams,
                          style: appTheme.textTheme.bodySmall!.copyWith(
                            // color: bgTextColor,
                            fontSize: 8,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          decoration: BoxDecoration(
                              color: bgTextColor,
                              borderRadius: BorderRadius.circular(4)),
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Text(
                            'T1',
                            style: theme.textTheme.bodySmall!.copyWith(
                              color: iconColor,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 4,
                        ),
                        Container(
                          decoration: BoxDecoration(
                              color: bgTextColor,
                              borderRadius: BorderRadius.circular(4)),
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Text(
                            'T2',
                            style: theme.textTheme.bodySmall!.copyWith(
                              color: iconColor,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
