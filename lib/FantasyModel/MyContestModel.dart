class MyContestResponse {
  final bool success;
  final int count;
  final List<MyContestModel> contests;

  MyContestResponse({
    required this.success,
    required this.count,
    required this.contests,
  });

  factory MyContestResponse.fromJson(Map<String, dynamic> json) {
    return MyContestResponse(
      success: json['success'] as bool,
      count: json['count'] as int? ?? 0,
      contests: (json['data'] as List)
          .map((e) => MyContestModel.fromJson(e))
          .toList(),
    );
  }
}

class MyContestModel {
  final String id;
  final String userId;
  final int matchId;
  final int captainPid;
  final int viceCaptainPid;
  final String teamAShortName;
  final String teamBShortName;
  final int teamACount;
  final int teamBCount;
  final String teamID;
  final bool isJoined;
  final String createdAt;
  final MyContestInfo? contests;

  MyContestModel({
    required this.id,
    required this.userId,
    required this.matchId,
    required this.captainPid,
    required this.viceCaptainPid,
    required this.teamAShortName,
    required this.teamBShortName,
    required this.teamACount,
    required this.teamBCount,
    required this.teamID,
    required this.isJoined,
    required this.createdAt,
    this.contests,
  });

  factory MyContestModel.fromJson(Map<String, dynamic> json) {
    return MyContestModel(
      id:             json['_id'] as String? ?? '',
      userId:         json['user_id'] as String? ?? '',
      matchId:        json['match_id'] as int? ?? 0,
      captainPid:     json['captain'] as int? ?? 0,
      viceCaptainPid: json['vice_captain'] as int? ?? 0,
      teamAShortName: json['team_a_short_name'] as String? ?? '',
      teamBShortName: json['team_b_short_name'] as String? ?? '',
      teamACount:     json['team_a_count'] as int? ?? 0,
      teamBCount:     json['team_b_count'] as int? ?? 0,
      teamID:         json['teamID'] as String? ?? '',
      isJoined:       json['is_joined'] as bool? ?? false,
      createdAt:      json['createdAt'] as String? ?? '',
      contests: json['contests'] != null
          ? MyContestInfo.fromJson(json['contests'])
          : null,
    );
  }
}

class MyContestInfo {
  final String title;
  final int prizePool;
  final int entryFee;
  final int totalSpots;
  final int spotsLeft;
  final int winners;
  final String contestType;

  MyContestInfo({
    required this.title,
    required this.prizePool,
    required this.entryFee,
    required this.totalSpots,
    required this.spotsLeft,
    required this.winners,
    required this.contestType,
  });

  factory MyContestInfo.fromJson(Map<String, dynamic> json) {
    return MyContestInfo(
      title:       json['title'] as String? ?? '',
      prizePool:   json['prize_pool'] as int? ?? 0,
      entryFee:    json['entry_fee'] as int? ?? 0,
      totalSpots:  json['total_spots'] as int? ?? 0,
      spotsLeft:   json['spots_left'] as int? ?? 0,
      winners:     json['winners'] as int? ?? 0,
      contestType: json['contest_type'] as String? ?? '',
    );
  }

  int get spotsFilled => totalSpots - spotsLeft;
  double get fillPercent =>
      totalSpots > 0 ? spotsFilled / totalSpots : 0.0;
}