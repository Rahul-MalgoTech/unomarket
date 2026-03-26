import 'dart:convert';
import 'package:fantacy11/FantasyModel/JoinContestModel.dart';
import 'package:fantacy11/FantasyRepo/JoinContestRepo.dart';
import 'package:fantacy11/app_config/styles.dart';
import 'package:fantacy11/features/components/contest_container.dart';
import 'package:fantacy11/predictFlow/Predict_Utils/CustomSnackBar/StatusMessage.dart';
import 'package:flutter/material.dart';
import 'package:fantacy11/FantasyVM/MyTeamVM.dart';
import 'package:provider/provider.dart';

// ══════════════════════════════════════════════════════
//  CONTEST CONFIRMATION SHEET
// ══════════════════════════════════════════════════════
class ContestConfirmationSheet extends StatefulWidget {
  final String entryFee;
  final double bonus;
  final double extraCash;
  final double deposit;
  final double winning;
  final VoidCallback onJoin;

  const ContestConfirmationSheet({
    super.key,
    required this.entryFee,
    required this.bonus,
    required this.extraCash,
    required this.deposit,
    required this.winning,
    required this.onJoin,
  });

  @override
  State<ContestConfirmationSheet> createState() =>
      _ContestConfirmationSheetState();
}

class _ContestConfirmationSheetState
    extends State<ContestConfirmationSheet> {
  bool _isJoining = false;

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    final double parsedFee = double.tryParse(
      widget.entryFee.replaceAll(RegExp(r'[₹\$,\s]'), ''),
    ) ??
        0.0;

    const double usableBonusPct = 0.0;
    const double extraCashPct = 0.0;
    final double usableBonusAmt = parsedFee * usableBonusPct / 100;
    final double extraCashAmt = parsedFee * extraCashPct / 100;
    final double totalPayable = parsedFee - usableBonusAmt - extraCashAmt;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Title + close ──
          Row(
            children: [
              Text(
                'Confirmation',
                style: theme.textTheme.headlineSmall!.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child:
                const Icon(Icons.close, color: Colors.black, size: 24),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // ── Wallet breakdown row ──
          Container(
            padding:
            const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _walletItem(theme, 'Bonus', '₹ ${widget.bonus}'),
                _divider(),
                _walletItem(
                    theme, 'Extra Cash', '₹ ${widget.extraCash}'),
                _divider(),
                _walletItem(theme, 'Deposit', '₹ ${widget.deposit}'),
                _divider(),
                _walletItem(theme, 'Winning', '₹ ${widget.winning}'),
              ],
            ),
          ),
          const SizedBox(height: 20),

          _amountRow(
            theme,
            label: 'Entry Fees',
            amount: '₹ ${widget.entryFee}',
            labelColor: Colors.black54,
            amountColor: Colors.black,
            isBold: true,
          ),
          const SizedBox(height: 12),

          _amountRow(
            theme,
            label:
            'Usable Cash Bonus (${usableBonusPct.toStringAsFixed(2)}%)',
            amount: '₹ - ${usableBonusAmt.toStringAsFixed(2)}',
            labelColor: Colors.black45,
            amountColor: Colors.black54,
          ),
          const SizedBox(height: 12),

          _amountRow(
            theme,
            label: 'Extra Cash (${extraCashPct.toStringAsFixed(2)}%)',
            amount: '₹ - ${extraCashAmt.toStringAsFixed(2)}',
            labelColor: Colors.black45,
            amountColor: Colors.black54,
          ),
          const SizedBox(height: 16),

          // ── Total Payable ──
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.red.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Text(
                  'Total Payable Amount',
                  style: theme.textTheme.bodyMedium!.copyWith(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const Spacer(),
                Text(
                  '₹ ${totalPayable.toStringAsFixed(2)}',
                  style: theme.textTheme.bodyMedium!.copyWith(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // ── Disclaimer ──
          Text(
            'By joining this contest you accept DELTA11 T&C & Privacy Policy '
                'Confirm that you are not a resident of Assam, Odisha, Telangana, '
                'Nagaland or Sikkim.',
            style: theme.textTheme.bodySmall!
                .copyWith(color: Colors.black45, fontSize: 11),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),

          // ── Join Contest button ──
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isJoining
                  ? null
                  : () async {
                setState(() => _isJoining = true);
                try {
                  Navigator.pop(context);
                  widget.onJoin();
                } finally {
                  if (mounted) setState(() => _isJoining = false);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: appTheme.primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: _isJoining
                  ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2),
              )
                  : Text(
                'Join Contest',
                style: theme.textTheme.bodyLarge!.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _walletItem(ThemeData theme, String label, String value) {
    return Column(
      children: [
        Text(label,
            style: theme.textTheme.bodySmall!
                .copyWith(fontSize: 11, color: Colors.black54)),
        const SizedBox(height: 4),
        Text(value,
            style: theme.textTheme.bodyMedium!.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.black)),
      ],
    );
  }

  Widget _divider() => Container(
      height: 30, width: 1, color: Colors.grey.shade300);

  Widget _amountRow(
      ThemeData theme, {
        required String label,
        required String amount,
        required Color labelColor,
        required Color amountColor,
        bool isBold = false,
      }) {
    return Row(
      children: [
        Text(label,
            style: theme.textTheme.bodyMedium!.copyWith(
                color: labelColor,
                fontSize: 13,
                fontWeight:
                isBold ? FontWeight.w600 : FontWeight.normal)),
        const Spacer(),
        Text(amount,
            style: theme.textTheme.bodyMedium!.copyWith(
                color: amountColor,
                fontSize: 13,
                fontWeight:
                isBold ? FontWeight.bold : FontWeight.normal)),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════
//  SELECT TEAM SHEET
// ══════════════════════════════════════════════════════
class SelectTeamSheet extends StatefulWidget {
  final ContestModel contestModel;
  final int matchId;
  final VoidCallback? onJoined;

  const SelectTeamSheet({
    super.key,
    required this.contestModel,
    required this.matchId,
    this.onJoined,
  });

  @override
  State<SelectTeamSheet> createState() => _SelectTeamSheetState();
}

class _SelectTeamSheetState extends State<SelectTeamSheet> {
  String? _selectedTeamId;
  bool _isJoining = false;
  final _repo = JoinContestRepository();

  Future<void> _joinContest(
      String teamId,
      OverlayState overlay) async {

    final double parsedFee = double.tryParse(
      widget.contestModel.entryTicket
          .replaceAll(RegExp(r'[₹\$,\s]'), ''),
    ) ?? 0.0;

    final double parsedPool = double.tryParse(
      widget.contestModel.amount
          .replaceAll(RegExp(r'[₹\$,\s]'), ''),
    ) ?? 0.0;

    final int totalSpots = int.tryParse(
      (widget.contestModel.spotsFilled ?? '0').replaceAll(',', ''),
    ) ?? 0;

    final int spotsLeft = int.tryParse(
      (widget.contestModel.spotsLeft ?? '0').replaceAll(',', ''),
    ) ?? 0;

    final request = JoinContestRequest(
      matchId: widget.matchId,
      isJoined: true,
      teamID: teamId,
      contests: ContestInfo(
        title: widget.contestModel.contestTitle,
        prizePool: parsedPool,
        entryFee: parsedFee,
        totalSpots: totalSpots,
        spotsLeft: spotsLeft,
        winners: 50,
        contestType: widget.contestModel.contestType,
      ),
    );

    try {
      final result = await _repo.joinContest(request);
      if (result.success) {
        Utils.snackBarWithOverlay(result.message, overlay);
        widget.onJoined?.call();
      } else {
        Utils.snackBarErrorWithOverlay(result.message, overlay);
      }
    } catch (e) {
      Utils.snackBarErrorWithOverlay(e.toString(), overlay);
    }
  }

  Widget build(BuildContext context)
  {
    var theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Title + close ──
          Row(
            children: [
              Text(
                'Select Team',
                style: theme.textTheme.headlineSmall!.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.close,
                    color: Colors.black, size: 24),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Select a team to join this contest',
            style: theme.textTheme.bodySmall!
                .copyWith(color: Colors.black45, fontSize: 12),
          ),
          const SizedBox(height: 16),

          // ── Team list ──
          Consumer<MyTeamViewModel>(
            builder: (context, myVm, _) {
              if (myVm.isLoading) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 30),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              if (myVm.teams.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 30),
                  child: Center(
                    child: Text(
                      'No teams created yet.\nCreate a team first!',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium!
                          .copyWith(color: Colors.black54),
                    ),
                  ),
                );
              }

              return ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight:
                  MediaQuery.of(context).size.height * 0.4,
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: myVm.teams.length,
                  itemBuilder: (context, index) {
                    final team = myVm.teams[index];
                    final isSelected =
                        _selectedTeamId == team.teamID;

                    return GestureDetector(
                      onTap: () => setState(
                              () => _selectedTeamId = team.teamID),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? appTheme.primaryColor
                                : Colors.grey.shade300,
                            width: isSelected ? 2 : 1,
                          ),
                          color: isSelected
                              ? appTheme.primaryColor
                              .withValues(alpha: 0.05)
                              : Colors.white,
                        ),
                        child: Row(
                          children: [
                            // ── Selection circle ──
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isSelected
                                      ? appTheme.primaryColor
                                      : Colors.grey,
                                  width: 2,
                                ),
                                color: isSelected
                                    ? appTheme.primaryColor
                                    : Colors.transparent,
                              ),
                              child: isSelected
                                  ? const Icon(Icons.check,
                                  color: Colors.white, size: 12)
                                  : null,
                            ),
                            const SizedBox(width: 12),

                            // ── Team info ──
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    team.teamName,
                                    style: theme.textTheme.bodyMedium!
                                        .copyWith(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                      color: Colors.black,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${team.teamSplit.teamA.name} ${team.teamSplit.teamA.count} | ${team.teamSplit.teamB.name} ${team.teamSplit.teamB.count}',
                                    style: theme.textTheme.bodySmall!
                                        .copyWith(
                                        color: Colors.black45,
                                        fontSize: 11),
                                  ),
                                ],
                              ),
                            ),

                            // ── Role counts ──
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'WK ${team.roleCount.wk} | BAT ${team.roleCount.bat}',
                                  style: theme.textTheme.bodySmall!
                                      .copyWith(
                                      color: Colors.black54,
                                      fontSize: 10),
                                ),
                                Text(
                                  'ALL ${team.roleCount.all} | BOWL ${team.roleCount.bowl}',
                                  style: theme.textTheme.bodySmall!
                                      .copyWith(
                                      color: Colors.black54,
                                      fontSize: 10),
                                ),
                              ],
                            ),

                            // ── Captain ──
                            const SizedBox(width: 8),
                            Column(
                              children: [
                                CircleAvatar(
                                  radius: 14,
                                  backgroundColor: Colors.red,
                                  child: Text(
                                    'C',
                                    style: theme.textTheme.bodySmall!
                                        .copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  team.captain.name.split(' ').last,
                                  style: theme.textTheme.bodySmall!
                                      .copyWith(
                                      color: Colors.black54,
                                      fontSize: 9),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),

          const SizedBox(height: 16),

          // ── Proceed button ──
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selectedTeamId == null
                  ? null
                  : () {
                // ── Save context before pop ──
                final ctx = context;
                final selectedId = _selectedTeamId!;
                final messenger = ScaffoldMessenger.of(context);
                final overlay = Overlay.of(context);
                Navigator.pop(context);
                showModalBottomSheet(
                  context: ctx,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) => ContestConfirmationSheet(
                    entryFee: widget.contestModel.entryTicket,
                    bonus: 50.0,
                    extraCash: 0,
                    deposit: 50.0,
                    winning: 0,
                    // ── API call on Join Contest tap ──
                    onJoin: () => _joinContest(selectedId, overlay),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _selectedTeamId == null
                    ? Colors.grey.shade300
                    : appTheme.primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: _isJoining
                  ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2),
              )
                  : Text(
                'Proceed',
                style: theme.textTheme.bodyLarge!.copyWith(
                  color: _selectedTeamId == null
                      ? Colors.black45
                      : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}