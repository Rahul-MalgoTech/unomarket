import 'dart:convert';
import 'package:fantacy11/FantasyModel/LeaderboardModel.dart';
import 'package:fantacy11/predictFlow/APIService/Remote/network/ApiEndPoints.dart';
import 'package:http/http.dart' as http;

class LeaderboardRepository {

  Future<LeaderboardResponse> getLeaderboard(int matchId) async {
    print("sddsds");
    final response = await http.get(
      Uri.parse('${ApiEndPoints().fantasyBaseUrl}/leaderboard?match_id=$matchId'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      print("?????/////${response.body}");
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      if (json['success'] == true) {
        return LeaderboardResponse.fromJson(json);
      }
      throw Exception(json['message'] ?? 'Failed to fetch leaderboard');
    }
    throw Exception('Server error: ${response.statusCode}');
  }
}