class ApiMatchModel {
  final int matchId;
  final String title;
  final String shortTitle;
  final String statusStr;
  final int status;
  final String dateStart;
  final String competitionTitle;
  final String teamAName;
  final String teamAShortName;
  final String teamALogo;
  final String teamBName;
  final String teamBShortName;
  final String teamBLogo;
  // ── Live match extra fields ──
  final String teamAScores;
  final String teamAOvers;
  final String teamBScores;
  final String teamBOvers;
  final String liveNote;
  final String gameStateStr;

  ApiMatchModel({
    required this.matchId,
    required this.title,
    required this.shortTitle,
    required this.statusStr,
    required this.status,
    required this.dateStart,
    required this.competitionTitle,
    required this.teamAName,
    required this.teamAShortName,
    required this.teamALogo,
    required this.teamBName,
    required this.teamBShortName,
    required this.teamBLogo,
    this.teamAScores = '',
    this.teamAOvers = '',
    this.teamBScores = '',
    this.teamBOvers = '',
    this.liveNote = '',
    this.gameStateStr = '',
  });

  factory ApiMatchModel.fromJson(Map<String, dynamic> json) {
    return ApiMatchModel(
      matchId: json['match_id'] ?? 0,
      title: json['title'] ?? '',
      shortTitle: json['short_title'] ?? '',
      statusStr: json['status_str'] ?? '',
      status: json['status'] ?? 0,
      dateStart: json['date_start_ist'] ?? json['date_start'] ?? '',
      competitionTitle: json['competition']?['title'] ?? '',
      teamAName: json['teama']?['name'] ?? '',
      teamAShortName: json['teama']?['short_name'] ?? '',
      teamALogo: json['teama']?['logo_url'] ?? '',
      teamBName: json['teamb']?['name'] ?? '',
      teamBShortName: json['teamb']?['short_name'] ?? '',
      teamBLogo: json['teamb']?['logo_url'] ?? '',
      teamAScores: json['teama']?['scores'] ?? '',
      teamAOvers: json['teama']?['overs'] ?? '',
      teamBScores: json['teamb']?['scores'] ?? '',
      teamBOvers: json['teamb']?['overs'] ?? '',
      liveNote: json['live'] ?? json['status_note'] ?? '',
      gameStateStr: json['game_state_str'] ?? '',
    );
  }

  bool get isLive => status == 3;

  String get timeLeft {
    try {
      final start = DateTime.parse(dateStart);
      final now = DateTime.now();
      final diff = start.difference(now);
      if (diff.isNegative) return statusStr;
      if (diff.inDays > 0) return '${diff.inDays}d ${diff.inHours % 24}h';
      if (diff.inHours > 0) return '${diff.inHours}h ${diff.inMinutes % 60}m';
      return '${diff.inMinutes}m';
    } catch (_) {
      return statusStr;
    }
  }
}