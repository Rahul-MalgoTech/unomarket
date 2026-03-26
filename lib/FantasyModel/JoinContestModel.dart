class JoinContestRequest {
  final int matchId;
  final bool isJoined;
  final String teamID; // ← add
  final ContestInfo contests;

  JoinContestRequest({
    required this.matchId,
    required this.isJoined,
    required this.teamID, // ← add
    required this.contests,
  });

  Map<String, dynamic> toJson() => {
    'match_id': matchId,
    'is_joined': isJoined,
    'teamID': teamID,    // ← add
    'contests': contests.toJson(),
  };
}

class ContestInfo {
  final String title;
  final double prizePool;
  final double entryFee;
  final int totalSpots;
  final int spotsLeft;
  final int winners;
  final String contestType;

  ContestInfo({
    required this.title,
    required this.prizePool,
    required this.entryFee,
    required this.totalSpots,
    required this.spotsLeft,
    required this.winners,
    required this.contestType,
  });

  Map<String, dynamic> toJson() => {
    'title': title,
    'prize_pool': prizePool,
    'entry_fee': entryFee,
    'total_spots': totalSpots,
    'spots_left': spotsLeft,
    'winners': winners,
    'contest_type': contestType,
  };
}

class JoinContestResponse {
  final bool success;
  final String message;

  JoinContestResponse({
    required this.success,
    required this.message,
  });

  factory JoinContestResponse.fromJson(Map<String, dynamic> json) {
    return JoinContestResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
    );
  }
}