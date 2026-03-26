import 'package:fantacy11/FantasyModel/MyTeamModel.dart';
import 'package:fantacy11/FantasyModel/SquadModel.dart';

class MatchDetailModel {
  final int matchId;
  final String title;
  final String shortTitle;
  final String subtitle;
  final String formatStr;
  final int status;
  final String statusStr;
  final String statusNote;
  final MatchDetailTeam teamA;
  final MatchDetailTeam teamB;
  final MatchDetailCompetition competition;
  final MatchDetailVenue venue;
  final String dateStartIst;
  final String result;
  final String winMargin;
  final List<SquadTeam> squads;

  const MatchDetailModel({
    required this.matchId,
    required this.title,
    required this.shortTitle,
    required this.subtitle,
    required this.formatStr,
    required this.status,
    required this.statusStr,
    required this.statusNote,
    required this.teamA,
    required this.teamB,
    required this.competition,
    required this.venue,
    required this.dateStartIst,
    required this.result,
    required this.winMargin,
    this.squads = const [],
  });

  factory MatchDetailModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;

    List<SquadTeam> squads = [];
    if (json.containsKey('squads')) {
      final squadsData = json['squads'] as Map<String, dynamic>;
      final squadsList = squadsData['squads'] as List? ?? [];
      squads = squadsList.map((e) => SquadTeam.fromJson(e)).toList();
    }

    return MatchDetailModel(
      matchId: data['match_id'] as int,
      title: data['title'] as String,
      shortTitle: data['short_title'] as String,
      subtitle: data['subtitle'] as String,
      formatStr: data['format_str'] as String,
      status: data['status'] as int,
      statusStr: data['status_str'] as String,
      statusNote: data['status_note'] as String? ?? '',
      teamA: MatchDetailTeam.fromJson(data['teama']),
      teamB: MatchDetailTeam.fromJson(data['teamb']),
      competition: MatchDetailCompetition.fromJson(data['competition']),
      venue: MatchDetailVenue.fromJson(data['venue']),
      dateStartIst: data['date_start_ist'] as String,
      result: data['result'] as String? ?? '',
      winMargin: data['win_margin'] as String? ?? '',
      squads: squads,
    );
  }

  // Convert SquadPlayer to Player
  Player _convertToPlayer(SquadPlayer squadPlayer) {
    return Player(
      pid: squadPlayer.pid,
      title: squadPlayer.title,
      shortName: squadPlayer.shortName,
      logoUrl: squadPlayer.logoUrl,
      thumbUrl: squadPlayer.thumbUrl,
      playingRole: squadPlayer.playingRole,
      fantasyPlayerRating: squadPlayer.fantasyPlayerRating,
      fantasyTotalPoints: squadPlayer.fantasyTotalPoints,
      battingStyle: squadPlayer.battingStyle,
      bowlingStyle: squadPlayer.bowlingStyle,
      nationality: squadPlayer.nationality,
      teamShortName: squadPlayer.teamAbbr,
      playing11: true, // Default to true for squad players
    );
  }

  // Get all players as Player objects
  List<Player> get allPlayers =>
      squads.expand((t) => t.players.map(_convertToPlayer)).toList();

  // Get players by role
  List<Player> byRole(String role) =>
      allPlayers.where((p) => p.playingRole == role).toList();

  // Role-specific getters
  List<Player> get wicketKeepers => byRole('wk');
  List<Player> get batsmen => byRole('bat');
  List<Player> get allRounders => byRole('all');
  List<Player> get bowlers => byRole('bowl');

  // Get team abbreviation for a player by PID
  String teamAbbrForPlayer(int pid) {
    for (final team in squads) {
      if (team.players.any((p) => p.pid == pid)) {
        return team.abbr;
      }
    }
    return '';
  }

  // Get player by PID
  Player? getPlayerByPid(int pid) {
    for (final team in squads) {
      try {
        final squadPlayer = team.players.firstWhere(
              (p) => p.pid == pid,
        );
        return _convertToPlayer(squadPlayer);
      } catch (e) {
        // Player not found in this team, continue to next team
        continue;
      }
    }
    return null;
  }
  // Get all players with playing11 status
  List<Player> getPlayingPlayers(List<int> playing11Pids) {
    return allPlayers.where((p) => playing11Pids.contains(p.pid)).toList();
  }

  // Get non-playing players
  List<Player> getNonPlayingPlayers(List<int> playing11Pids) {
    return allPlayers.where((p) => !playing11Pids.contains(p.pid)).toList();
  }

  // Check if a player is in playing 11
  bool isInPlaying11(int pid, List<int> playing11Pids) {
    return playing11Pids.contains(pid);
  }

  // Get total points for selected players
  double calculateTotalPoints(
      List<Player> selectedPlayers, int captainPid, int viceCaptainPid) {
    double total = 0;

    for (var player in selectedPlayers) {
      double pts = 0;

      if (player.fantasyTotalPoints is num) {
        pts = (player.fantasyTotalPoints as num).toDouble();
      } else {
        pts = double.tryParse(player.fantasyTotalPoints.toString()) ?? 0;
      }

      if (player.pid == captainPid) {
        pts *= 2;
      } else if (player.pid == viceCaptainPid) {
        pts *= 1.5;
      }

      total += pts;
    }

    return total;
  }

  // Get team counts for selected players
  Map<String, int> getTeamCounts(List<Player> selectedPlayers) {
    int teamACount = 0;
    int teamBCount = 0;

    for (var player in selectedPlayers) {
      final abbr = teamAbbrForPlayer(player.pid);
      if (abbr == teamA.shortName) {
        teamACount++;
      } else if (abbr == teamB.shortName) {
        teamBCount++;
      }
    }

    return {
      'teamA': teamACount,
      'teamB': teamBCount,
    };
  }

  // Get role counts for selected players
  Map<String, int> getRoleCounts(List<Player> selectedPlayers) {
    return {
      'wk': selectedPlayers.where((p) => p.playingRole == 'wk').length,
      'bat': selectedPlayers.where((p) => p.playingRole == 'bat').length,
      'all': selectedPlayers.where((p) => p.playingRole == 'all').length,
      'bowl': selectedPlayers.where((p) => p.playingRole == 'bowl').length,
    };
  }
}

class MatchDetailTeam {
  final int teamId;
  final String name;
  final String shortName;
  final String logoUrl;
  final String scoresFull;
  final String scores;
  final String overs;

  const MatchDetailTeam({
    required this.teamId,
    required this.name,
    required this.shortName,
    required this.logoUrl,
    required this.scoresFull,
    required this.scores,
    required this.overs,
  });

  factory MatchDetailTeam.fromJson(Map<String, dynamic> json) {
    return MatchDetailTeam(
      teamId: json['team_id'] as int,
      name: json['name'] as String,
      shortName: json['short_name'] as String,
      logoUrl: json['logo_url'] as String? ?? '',
      scoresFull: json['scores_full'] as String? ?? '',
      scores: json['scores'] as String? ?? '',
      overs: json['overs'] as String? ?? '',
    );
  }
}

class MatchDetailCompetition {
  final int cid;
  final String title;
  final String matchFormat;
  final String season;

  const MatchDetailCompetition({
    required this.cid,
    required this.title,
    required this.matchFormat,
    required this.season,
  });

  factory MatchDetailCompetition.fromJson(Map<String, dynamic> json) {
    return MatchDetailCompetition(
      cid: json['cid'] as int,
      title: json['title'] as String,
      matchFormat: json['match_format'] as String,
      season: json['season'] as String,
    );
  }
}

class MatchDetailVenue {
  final String name;
  final String location;
  final String country;

  const MatchDetailVenue({
    required this.name,
    required this.location,
    required this.country,
  });

  factory MatchDetailVenue.fromJson(Map<String, dynamic> json) {
    return MatchDetailVenue(
      name: json['name'] as String,
      location: json['location'] as String,
      country: json['country'] as String,
    );
  }
}