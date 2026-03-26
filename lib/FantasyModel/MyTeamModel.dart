// ================= HELPER =================
double calculateTotalPointsSimple(
    List<Player> players,
    int captain,
    int viceCaptain,
    ) {
  double total = 0;

  for (var p in players) {
    double pts = 0;

    if (p.fantasyTotalPoints is num) {
      pts = (p.fantasyTotalPoints as num).toDouble();
    } else {
      pts = double.tryParse(p.fantasyTotalPoints.toString()) ?? 0;
    }

    if (p.pid == captain) {
      pts *= 2;
    } else if (p.pid == viceCaptain) {
      pts *= 1.5;
    }

    total += pts;
  }

  return total;
}

// ================= RESPONSE =================
class MyTeamResponse {
  final bool success;
  final List<MyTeamModel> teams;

  MyTeamResponse({required this.success, required this.teams});

  factory MyTeamResponse.fromJson(Map<String, dynamic> json) {
    final teams = (json['data'] as List)
        .map((e) => MyTeamModel.fromJson(e))
        .toList();

    final details = (json['p'] as List? ?? [])
        .map((e) => MyTeamDetailModel.fromJson(e))
        .toList();

    final detailMap = {
      for (var d in details) d.teamID: d
    };

    final finalTeams = teams.map((team) {
      return team.copyWith(
        detail: detailMap[team.teamID],
      );
    }).toList();

    return MyTeamResponse(
      success: json['success'] ?? false,
      teams: finalTeams,
    );
  }
}

// ================= TEAM =================
class MyTeamModel {
  final String teamID;
  final String teamName;
  final int totalPlayers;
  final TeamSplit teamSplit;
  final RoleCount roleCount;
  final PlayerInfo captain;
  final PlayerInfo viceCaptain;
  final double totalPoints;
  final MyTeamDetailModel? detail;
  final int matchStatus;

  MyTeamModel({
    required this.teamID,
    required this.teamName,
    required this.totalPlayers,
    required this.teamSplit,
    required this.roleCount,
    required this.captain,
    required this.viceCaptain,
    required this.totalPoints,
    required this.matchStatus,
    this.detail,
  });

  factory MyTeamModel.fromJson(Map<String, dynamic> json) {
    return MyTeamModel(
      teamID: json['teamID'] ?? json['team_id'],
      teamName: json['team_name'] ?? '',
      totalPlayers: json['total_players'] ?? 0,
      teamSplit: TeamSplit.fromJson(json['team_split']),
      roleCount: RoleCount.fromJson(json['role_count']),
      captain: PlayerInfo.fromJson(json['captain']),
      viceCaptain: PlayerInfo.fromJson(json['vice_captain']),
      matchStatus: json['matchStatus'] ?? 0,
      totalPoints: (json['totalPoints'] ?? 0).toDouble(),
    );
  }

  MyTeamModel copyWith({
    double? totalPoints,
    MyTeamDetailModel? detail,
  }) {
    return MyTeamModel(
      teamID: teamID,
      teamName: teamName,
      totalPlayers: totalPlayers,
      teamSplit: teamSplit,
      roleCount: roleCount,
      captain: captain,
      viceCaptain: viceCaptain,
      totalPoints: totalPoints ?? this.totalPoints,
      matchStatus: matchStatus,
      detail: detail ?? this.detail,
    );
  }
}

// ================= DETAIL =================
class MyTeamDetailModel {
  final ContestInfo contests;
  final String teamID;
  final List<Player> players;
  final int captain;
  final int viceCaptain;
  final String teamAShortName;
  final String teamBShortName;
  final int teamACount;
  final int teamBCount;
  final bool isJoined;

  MyTeamDetailModel({
    required this.contests,
    required this.teamID,
    required this.players,
    required this.captain,
    required this.viceCaptain,
    required this.teamAShortName,
    required this.teamBShortName,
    required this.teamACount,
    required this.teamBCount,
    required this.isJoined,
  });

  factory MyTeamDetailModel.fromJson(Map<String, dynamic> json) {
    return MyTeamDetailModel(
      contests: ContestInfo.fromJson(json['contests']),
      teamID: json['teamID'] ?? '',
      players: (json['players'] as List? ?? [])
          .map((e) => Player.fromJson(e))
          .toList(),
      captain: json['captain'] ?? 0,
      viceCaptain: json['vice_captain'] ?? 0,
      teamAShortName: json['team_a_short_name'] ?? '',
      teamBShortName: json['team_b_short_name'] ?? '',
      teamACount: json['team_a_count'] ?? 0,
      teamBCount: json['team_b_count'] ?? 0,
      isJoined: json['is_joined'] ?? false,
    );
  }
}

// ================= PLAYER =================
class Player {
  final int pid;
  final String title;
  final String shortName;
  final String logoUrl;
  final String thumbUrl;
  final String playingRole;
  final double fantasyPlayerRating;
  final dynamic fantasyTotalPoints;
  final String battingStyle;
  final String bowlingStyle;
  final String nationality;
  final String teamShortName;
  final bool playing11;

  Player({
    required this.pid,
    required this.title,
    required this.shortName,
    required this.logoUrl,
    required this.thumbUrl,
    required this.playingRole,
    required this.fantasyPlayerRating,
    required this.fantasyTotalPoints,
    required this.battingStyle,
    required this.bowlingStyle,
    required this.nationality,
    required this.teamShortName,
    required this.playing11,
  });

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      pid: json['pid'] ?? 0,
      title: json['title'] ?? '',
      shortName: json['short_name'] ?? '',
      logoUrl: json['logo_url'] ?? '',
      thumbUrl: json['thumb_url'] ?? '',
      playingRole: json['playing_role'] ?? '',
      fantasyPlayerRating: (json['fantasy_player_rating'] ?? 0).toDouble(),
      fantasyTotalPoints: json['fantasy_total_points'] ?? 0,
      battingStyle: json['batting_style'] ?? '',
      bowlingStyle: json['bowling_style'] ?? '',
      nationality: json['nationality'] ?? '',
      teamShortName: json['team_short_name'] ?? '',
      playing11: json['playing11'] ?? json['playing_11'] ?? false,
    );
  }

  // Add this method to convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'pid': pid,
      'title': title,
      'short_name': shortName,
      'logo_url': logoUrl,
      'thumb_url': thumbUrl,
      'playing_role': playingRole,
      'fantasy_player_rating': fantasyPlayerRating,
      'fantasy_total_points': fantasyTotalPoints,
      'batting_style': battingStyle,
      'bowling_style': bowlingStyle,
      'nationality': nationality,
      'team_short_name': teamShortName,
      'playing11': playing11,
    };
  }

  // Add this getter for role label
  String get roleLabel {
    switch (playingRole) {
      case 'wk':
        return 'WK';
      case 'bat':
        return 'BAT';
      case 'all':
        return 'ALL';
      case 'bowl':
        return 'BOWL';
      default:
        return playingRole.toUpperCase();
    }
  }
}

// ================= SMALL MODELS =================
class ContestInfo {
  final String title;
  final int prizePool;

  ContestInfo({required this.title, required this.prizePool});

  factory ContestInfo.fromJson(Map<String, dynamic> json) {
    return ContestInfo(
      title: json['title'] ?? '',
      prizePool: json['prize_pool'] ?? 0,
    );
  }
}

class PlayerInfo {
  final String name;
  final String image;

  PlayerInfo({required this.name, required this.image});

  factory PlayerInfo.fromJson(Map<String, dynamic> json) {
    return PlayerInfo(
      name: json['name'] ?? '',
      image: json['image'] ?? '',
    );
  }
}

class TeamSplit {
  final TeamSplitEntry teamA;
  final TeamSplitEntry teamB;

  TeamSplit({required this.teamA, required this.teamB});

  factory TeamSplit.fromJson(Map<String, dynamic> json) {
    return TeamSplit(
      teamA: TeamSplitEntry.fromJson(json['teamA']),
      teamB: TeamSplitEntry.fromJson(json['teamB']),
    );
  }
}

class TeamSplitEntry {
  final String name;
  final int count;

  TeamSplitEntry({required this.name, required this.count});

  factory TeamSplitEntry.fromJson(Map<String, dynamic> json) {
    return TeamSplitEntry(
      name: json['name'] ?? '',
      count: json['count'] ?? 0,
    );
  }
}

class RoleCount {
  final int wk;
  final int bat;
  final int all;
  final int bowl;

  RoleCount({
    required this.wk,
    required this.bat,
    required this.all,
    required this.bowl,
  });

  factory RoleCount.fromJson(Map<String, dynamic> json) {
    return RoleCount(
      wk: json['WK'] ?? 0,
      bat: json['BAT'] ?? 0,
      all: json['ALL'] ?? 0,
      bowl: json['BOWL'] ?? 0,
    );
  }
}