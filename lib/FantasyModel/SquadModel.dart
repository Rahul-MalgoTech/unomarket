class SquadResponse {
  final bool success;
  final List<SquadTeam> squads;

  SquadResponse({required this.success, required this.squads});

  factory SquadResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    final squads = (data['squads'] as List)
        .map((e) => SquadTeam.fromJson(e))
        .toList();
    return SquadResponse(success: json['success'], squads: squads);
  }
}

class SquadTeam {
  final String teamId;
  final String title;
  final String logoUrl;
  final String abbr;
  final List<SquadPlayer> players;
  final List<String> lastMatchPlayedIds;

  SquadTeam({
    required this.teamId,
    required this.title,
    required this.logoUrl,
    required this.abbr,
    required this.players,
    required this.lastMatchPlayedIds,
  });

  factory SquadTeam.fromJson(Map<String, dynamic> json) {
    final team = json['team'] as Map<String, dynamic>;
    final players = (json['players'] as List)
        .map((e) => SquadPlayer.fromJson(e))
        .toList();
    final lastPlayed = (json['last_match_played'] as List)
        .map((e) => e['player_id'].toString())
        .toList();
    return SquadTeam(
      teamId: json['team_id'].toString(),
      title: json['title'] ?? '',
      logoUrl: team['logo_url'] ?? '',
      abbr: team['abbr'] ?? '',
      players: players,
      lastMatchPlayedIds: lastPlayed,
    );
  }
}

class SquadPlayer {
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
  final String teamAbbr; // ← add this field

  SquadPlayer({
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
    this.teamAbbr = '', // ← default empty
  });

  double get pointsAsDouble {
    if (fantasyTotalPoints is num) {
      return (fantasyTotalPoints as num).toDouble();
    }
    return fantasyPlayerRating;
  }

  double getDisplayPoints(int matchStatus) {
    // ✅ LIVE match → use total points
    if (matchStatus == 3) {
      if (fantasyTotalPoints is String) {
        return double.tryParse(fantasyTotalPoints) ?? 0.0;
      } else if (fantasyTotalPoints is num) {
        return (fantasyTotalPoints as num).toDouble();
      }
      return 0.0;
    }

    // ❌ NOT LIVE → always rating
    return fantasyPlayerRating;
  }

  factory SquadPlayer.fromJson(Map<String, dynamic> json) {
    return SquadPlayer(
      pid: json['pid'] ?? 0,
      title: json['title'] ?? '',
      shortName: json['short_name'] ?? '',
      logoUrl: json['logo_url'] ?? '',
      thumbUrl: json['thumb_url'] ?? '',
      playingRole: json['playing_role'] ?? '',
      fantasyPlayerRating: (json['fantasy_player_rating'] ?? 0).toDouble(),
      fantasyTotalPoints: json['fantasy_total_points'] ?? '0',
      battingStyle: json['batting_style'] ?? '',
      bowlingStyle: json['bowling_style'] ?? '',
      nationality: json['nationality'] ?? '',
      teamAbbr: json['team_short_name'] ?? '', // ← parse from json
    );
  }

  Map<String, dynamic> toJson() => {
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
    'team_short_name': teamAbbr, // ← now works
  };

  String get roleLabel {
    switch (playingRole) {
      case 'wk': return 'WK';
      case 'bat': return 'BAT';
      case 'all': return 'ALL';
      case 'bowl': return 'BOWL';
      default: return playingRole.toUpperCase();
    }
  }
}