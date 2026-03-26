import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:fantacy11/FantasyModel/UpcomingMatchModel.dart';
import 'package:fantacy11/FantasyVM/MatchDetailVM.dart';
import 'package:fantacy11/FantasyVM/MyContestVM.dart';
import 'package:fantacy11/FantasyVM/MyTeamVM.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:fantacy11/app_config/shimmer.dart';
import 'package:fantacy11/app_config/styles.dart';
import 'package:fantacy11/features/components/contest_container.dart';
import 'package:fantacy11/features/components/custom_button.dart';
import 'package:fantacy11/features/components/custom_scaffold.dart';
import 'package:fantacy11/features/components/my_team_container.dart';
import 'package:fantacy11/features/components/signle_team_container.dart';
import 'package:fantacy11/features/home/create_new_team.dart';
import 'package:fantacy11/features/home/mycontestContainer.dart';
import 'package:fantacy11/features/wallet/wallet.dart';
import 'package:fantacy11/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Contests extends StatefulWidget {
  final ApiMatchModel match; // ← added

  const Contests({super.key, required this.match});

  @override
  State<Contests> createState() => _ContestsState();
}

class _ContestsState extends State<Contests> {
  late final MatchDetailViewModel _vm;
  late final MyTeamViewModel _myTeamVm;
  late final MyContestViewModel _myContestVm;

  @override
  void initState() {
    super.initState();
    _vm = MatchDetailViewModel();
    _myTeamVm = MyTeamViewModel();
    _myContestVm = MyContestViewModel();// ← add
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _vm.fetchMatchById(widget.match.matchId);
      _myTeamVm.fetchMyTeams(widget.match.matchId);
      _myContestVm.fetchMyContests(widget.match.matchId);
// ← add
    });
  }

  @override
  void dispose() {
    _vm.dispose();
    _myTeamVm.dispose();
    _myContestVm.dispose();// ← add
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var locale = S.of(context);

    return ChangeNotifierProvider.value(
      value: _vm,
      child: Consumer<MatchDetailViewModel>(
        builder: (context, vm, _) {
          return CustomScaffold(

            pageTitle: widget.match.timeLeft,
            actions: [
              IconButton(
                icon: Icon(Icons.notifications_sharp, color: iconColor),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (BuildContext context) {
                      return const SetReminderSheet(); // ← unchanged
                    },
                  );
                },
              ),
              IconButton(
                icon: Icon(
                    Icons.account_balance_wallet_sharp, color: iconColor),
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const Wallet())),
              ),
            ],
            tabBarItems: [
              Tab(text: locale.contests),
              Tab(text: locale.myContestsTwo),
              Tab(text: locale.myTeamThree),
            ],
            // ── Only this changed — was: const SingleTeamContainer() ──
            tabBarChild: vm.isLoading
                ?  _MatchHeaderSkeleton()
                : vm.hasData
                ?   SingleTeamContainer(matchData: widget.match)
                : _MatchHeaderFallback(match: widget.match),
            // ── Everything below is identical to your original ────────
            tabBarViewItems: [
              FadedSlideAnimation(
                beginOffset: const Offset(0, 2),
                endOffset: const Offset(0, 0),
                slideCurve: Curves.linearToEaseOut,
                child: Stack(
                  children: [
                    ListView(
                      padding: EdgeInsets.zero,
                      physics: const BouncingScrollPhysics(),
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16.0, vertical: 12),
                          child: Text(
                            locale.maxContest,
                            style: appTheme.textTheme.headlineSmall!
                                .copyWith(fontSize: 16),
                          ),
                        ),
                        ContestContainer(ContestModel(
                          onJoined: () {
                            _myContestVm.fetchMyContests(widget.match.matchId); // ✅ refresh
                            // ✅ switch to My Contests tab
                          },
                          matchId: widget.match.matchId,

                          entryType: locale.multipleEntries,
                          contestTitle: 'Mega Contest',  // ← add
                          contestType: 'Grand League',
                          amount: '\$5,00,000',
                          winner: '60% Winners | 1st \$50,000',
                          entryTicket: '\$20',
                          color1: Colors.green,
                          color2: Colors.red,
                          color3: bgTextColor,
                          color4: bgTextColor,
                          spotsFilled: '10,000',
                          spotsLeft: '5,670',
                        )),
                        ContestContainer(ContestModel(
                          onJoined: () {
                            _myContestVm.fetchMyContests(widget.match.matchId); // ✅ refresh
                            // ✅ switch to My Contests tab
                          },
                          matchId: widget.match.matchId,
                          contestTitle: 'Mega Contest',  // ← add
                          contestType: 'Grand League',
                          entryType: locale.multipleEntries,
                          amount: '\$1,00,000',
                          winner: '50% Winners | 1st \$10,000',
                          entryTicket: '\$15',
                          color1: Colors.green,
                          color2: Colors.orange,
                          color3: Colors.red,
                          color4: bgTextColor,
                          spotsFilled: '30,000',
                          spotsLeft: '3,875',
                        )),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16.0, vertical: 8),
                          child: Text(
                            locale.headToHead,
                            style: appTheme.textTheme.headlineSmall!
                                .copyWith(fontSize: 16),

                          ),
                        ),
                        ContestContainer(ContestModel(
                          onJoined: () {
                            _myContestVm.fetchMyContests(widget.match.matchId); // ✅ refresh
                            // ✅ switch to My Contests tab
                          },
                          matchId: widget.match.matchId,
                          contestTitle: 'Mega Contest',  // ← add
                          contestType: 'Grand League',
                          entryType: locale.singleEntry,
                          amount: '\$500',
                          winner: '50% Winners | 1st \$10,000',
                          entryTicket: '\$15',
                          color1: Colors.green,
                          color2: Colors.yellow,
                          color3: bgTextColor,
                          color4: bgTextColor,
                          spotsFilled: '2',
                          spotsLeft: '1',
                        )),
                        ContestContainer(ContestModel(
                          onJoined: () {
                            _myContestVm.fetchMyContests(widget.match.matchId); // ✅ refresh
                            // ✅ switch to My Contests tab
                          },
                          matchId: widget.match.matchId,
                          contestTitle: 'Mega Contest',  // ← add
                          contestType: 'Grand League',
                          entryType: locale.singleEntry,
                          amount: '\$100',
                          winner: '50% Winners | 1st \$10,000',
                          entryTicket: '\$52',
                          color1: bgTextColor,
                          color2: bgTextColor,
                          color3: bgTextColor,
                          color4: bgTextColor,
                          spotsFilled: '2',
                          spotsLeft: '1',
                        )),
                        ContestContainer(ContestModel(
                          onJoined: () {
                            _myContestVm.fetchMyContests(widget.match.matchId); // ✅ refresh
                            // ✅ switch to My Contests tab
                          },
                          matchId: widget.match.matchId,
                          contestTitle: 'Mega Contest',  // ← add
                          contestType: 'Grand League',
                          entryType: locale.singleEntry,
                          amount: '\$100',
                          winner: '50% Winners | 1st \$10,000',
                          entryTicket: '\$52',
                          color1: Colors.green,
                          color2: Colors.orange,
                          color3: Colors.red,
                          color4: bgTextColor,
                          spotsFilled: '1',
                          spotsLeft: '2',
                        )),
                      ],
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: FadedScaleAnimation(
                        child: CustomButton(
                          margin: const EdgeInsets.symmetric(
                              vertical: 30, horizontal: 70),
                          text: locale.createTeam,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => CreateNewTeam(match: widget.match, onTeamCreated: () {
                                  _myTeamVm.fetchMyTeams(widget.match.matchId); // ✅ refresh My Teams
                                },)),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ChangeNotifierProvider.value(
                value: _myContestVm,
                child: Consumer<MyContestViewModel>(
                  builder: (context, myVm, _) {
                    return Stack(
                      children: [
                        myVm.isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : myVm.hasError
                            ? Center(child: Text(myVm.errorMessage,style: TextStyle(color: Colors.black),))
                            : myVm.contests.isEmpty
                            ? const Center(
                            child: Text('No contests joined yet',style: TextStyle(color: Colors.black),))
                            : ListView.builder(
                          itemCount: myVm.contests.length,
                          itemBuilder: (context, index) =>
                              MyContestContainer(
                                match: widget.match,
                                  team: myVm.contests[index]),
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: FadedScaleAnimation(
                            child: CustomButton(
                              margin: const EdgeInsets.symmetric(
                                  vertical: 30, horizontal: 70),
                              text: locale.createTeam,
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) =>
                                        CreateNewTeam(match: widget.match,
                                          onTeamCreated: () {
                                            _myTeamVm.fetchMyTeams(widget.match.matchId); // ✅ refresh My Teams
                                          },
                                        )),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              // 3rd tab — My Teams
              FadedSlideAnimation(
                beginOffset: const Offset(0, 2),
                endOffset: const Offset(0, 0),
                slideCurve: Curves.linearToEaseOut,
                child: ChangeNotifierProvider.value(
                  value: _myTeamVm,
                  child: Consumer<MyTeamViewModel>(
                    builder: (context, myVm, _) {
                      return Stack(
                        children: [
                          myVm.isLoading
                              ? const MatchListSkeleton(count: 5)
                              : myVm.hasError
                              ? Center(child: Text(myVm.errorMessage,style: TextStyle(color: Colors.black),))
                              : myVm.teams.isEmpty
                              ? const Center(child: Text('No teams created yet',style: TextStyle(color: Colors.black),))
                              : ListView.builder(
                            itemCount: myVm.teams.length,
                            itemBuilder: (context, index) =>
                                MyTeamContainer(team: myVm.teams[index],
                                  match: widget.match,
                                  onRefresh: () {
                                    // Refresh the specific team or all teams
                                    myVm.fetchMyTeams(widget.match.matchId);
                                    // Optional: Show a success message

                                  },
                                  // onRefresh: () {
                                  //   myVm.fetchMyTeams(widget.match.matchId);
                                  // },
                                ),
                          ),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: FadedScaleAnimation(
                              child: CustomButton(
                                margin: const EdgeInsets.symmetric(
                                    vertical: 30, horizontal: 70),
                                text: locale.createTeam,
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => CreateNewTeam(match: widget.match,
                                        onTeamCreated: () {
                                          _myTeamVm.fetchMyTeams(widget.match.matchId);
                                        },
                                      )),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ── Dynamic header widgets (same as MatchDetailContests) ──────────

class _MatchHeader extends StatelessWidget {
  final MatchDetailViewModel vm;
  const _MatchHeader({required this.vm});

  @override
  Widget build(BuildContext context) {
    final m = vm.match!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(m.competition.title,
              style: const TextStyle(color: Colors.white70, fontSize: 11),
              overflow: TextOverflow.ellipsis),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    _logo(m.teamA.logoUrl),
                    const SizedBox(height: 4),
                    Text(m.teamA.shortName,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13)),
                    if (m.teamA.scoresFull.isNotEmpty)
                      Text(m.teamA.scoresFull,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 10)),
                  ],
                ),
              ),
              Column(
                children: [
                  Text('VS',
                      style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.6),
                          fontSize: 12,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(m.formatStr,
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 10)),
                ],
              ),
              Expanded(
                child: Column(
                  children: [
                    _logo(m.teamB.logoUrl),
                    const SizedBox(height: 4),
                    Text(m.teamB.shortName,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13)),
                    if (m.teamB.scoresFull.isNotEmpty)
                      Text(m.teamB.scoresFull,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 10)),
                  ],
                ),
              ),
            ],
          ),
          if (m.result.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(m.result,
                style: const TextStyle(
                    color: Colors.greenAccent, fontSize: 11)),
          ],
        ],
      ),
    );
  }

  Widget _logo(String url) {
    if (url.isEmpty) {
      return const Icon(Icons.sports_cricket, color: Colors.white, size: 36);
    }
    return Image.network(url, width: 40, height: 40,
        errorBuilder: (_, __, ___) =>
        const Icon(Icons.sports_cricket, color: Colors.white, size: 36));
  }
}

class _MatchHeaderFallback extends StatelessWidget {
  final ApiMatchModel match;
  const _MatchHeaderFallback({required this.match});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Image.network(match.teamALogo, width: 40, height: 40,
              errorBuilder: (_, __, ___) =>
              const Icon(Icons.sports_cricket, color: Colors.white)),
          const SizedBox(width: 8),
          Text(match.teamAShortName,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14)),
          const Spacer(),
          Text(match.timeLeft,
              style: const TextStyle(
                  color: Colors.red, fontWeight: FontWeight.bold)),
          const Spacer(),
          Text(match.teamBShortName,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14)),
          const SizedBox(width: 8),
          Image.network(match.teamBLogo, width: 40, height: 40,
              errorBuilder: (_, __, ___) =>
              const Icon(Icons.sports_cricket, color: Colors.white)),
        ],
      ),
    );
  }
}

class _MatchHeaderSkeleton extends StatelessWidget {
  const _MatchHeaderSkeleton();

  @override
  Widget build(BuildContext context) {
    return MatchCardSkeleton();
  }
}

// ── SetReminderSheet — completely unchanged ───────────────────────
class SetReminderSheet extends StatefulWidget {
  const SetReminderSheet({super.key});

  @override
  SetReminderSheetState createState() => SetReminderSheetState();
}

class SetReminderSheetState extends State<SetReminderSheet> {
  bool match = false;
  bool tour = false;

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var locale = S.of(context);
    return FadedSlideAnimation(
      beginOffset: const Offset(0, 1),
      endOffset: const Offset(0, 0),
      slideCurve: Curves.linearToEaseOut,
      child: Container(
        height: 200,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12)),
          color: Colors.black,
        ),
        child: Column(
          children: [
            ListTile(
              leading: Icon(Icons.notifications_sharp, color: iconColor),
              title: Text(locale.setMatchReminder,
                  style: theme.textTheme.titleSmall),
              onTap: () => Navigator.pop(context),
              tileColor: Colors.black,
            ),
            ListTile(
              title: Text(locale.matchvs,
                  style:
                  theme.textTheme.bodyMedium!.copyWith(fontSize: 14)),
              subtitle: Text(locale.willSend,
                  style: theme.textTheme.titleSmall!
                      .copyWith(fontSize: 9, color: bgTextColor)),
              trailing: Switch(
                value: match,
                activeColor: theme.primaryColor,
                onChanged: (value) => setState(() => match = value),
              ),
              tileColor: bgColor,
            ),
            ListTile(
              tileColor: bgColor,
              title: Text(locale.tour,
                  style:
                  theme.textTheme.bodyMedium!.copyWith(fontSize: 14)),
              subtitle: Text(locale.willSend,
                  style: theme.textTheme.titleSmall!
                      .copyWith(fontSize: 9, color: bgTextColor)),
              trailing: Switch(
                value: tour,
                activeColor: theme.primaryColor,
                onChanged: (value) => setState(() => tour = value),
              ),
            ),
          ],
        ),
      ),
    );
  }
}