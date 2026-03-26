class CreateTeamRequest {
  final int matchId;
  final List<Map<String, dynamic>> players;
  final int captain;
  final int viceCaptain;
  final String teamAShortName;
  final String teamBShortName;
  final int teamACount; // ← add
  final int teamBCount; // ← add

  CreateTeamRequest({
    required this.matchId,
    required this.players,
    required this.captain,
    required this.viceCaptain,
    required this.teamAShortName,
    required this.teamBShortName,
    required this.teamACount, // ← add
    required this.teamBCount, // ← add
  });

  Map<String, dynamic> toJson() => {
    'match_id': matchId,
    'players': players,
    'captain': captain,
    'vice_captain': viceCaptain,
    'team_a_short_name': teamAShortName,
    'team_b_short_name': teamBShortName,
    'team_a_count': teamACount, // ← add
    'team_b_count': teamBCount, // ← add
  };
}
class CreateTeamResponse {
  final bool success;
  final String message;
  final String teamId;

  CreateTeamResponse({
    required this.success,
    required this.message,
    required this.teamId,
  });

  factory CreateTeamResponse.fromJson(Map<String, dynamic> json) {
    return CreateTeamResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      teamId: (json['data'] as Map<String, dynamic>)['_id'] as String,
    );
  }
}