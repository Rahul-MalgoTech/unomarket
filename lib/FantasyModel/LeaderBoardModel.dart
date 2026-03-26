class LeaderboardResponse {
  final bool success;
  final int count;
  final List<LeaderboardEntry> data;

  LeaderboardResponse({
    required this.success,
    required this.count,
    required this.data,
  });

  factory LeaderboardResponse.fromJson(Map<String, dynamic> json) {
    return LeaderboardResponse(
      success: json['success'] ?? false,
      count: json['count'] ?? 0,
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => LeaderboardEntry.fromJson(e))
          .toList(),
    );
  }
}

class LeaderboardEntry {
  final String id;
  final String userId; // static string
  final String teamID;
  final double totalMatchPoints;
  final int rank;
  final bool isCurrentUser;

  LeaderboardEntry({
    required this.id,
    required this.userId,
    required this.teamID,
    required this.totalMatchPoints,
    required this.rank,
    required this.isCurrentUser,
  });

  factory LeaderboardEntry.fromJson(Map<String, dynamic> json) {
    return LeaderboardEntry(
      id: json['_id']?.toString() ?? '',

      // ✅ SAFE: always convert to string
      userId: json['user_id'] is String
          ? json['user_id']
          : (json['user_id']?['_id']?.toString() ?? ''),

      teamID: json['teamID']?.toString() ?? '',

      // ✅ SAFE: handles int / double / null
      totalMatchPoints:
      (json['total_match_points'] is num)
          ? (json['total_match_points'] as num).toDouble()
          : double.tryParse(json['total_match_points']?.toString() ?? '0') ?? 0.0,

      rank: (json['rank'] is int)
          ? json['rank']
          : int.tryParse(json['rank']?.toString() ?? '0') ?? 0,

      isCurrentUser: json['isCurrentUser'] == true,
    );
  }

  /// Optional helper (safe UI usage)
  String get shortUserId {
    if (userId.isEmpty) return '';
    return userId.length > 8 ? userId.substring(0, 8) : userId;
  }
}