import 'dart:convert';
import 'package:fantacy11/FantasyModel/MyContestModel.dart';
import 'package:fantacy11/predictFlow/APIService/Remote/network/ApiEndPoints.dart';
import 'package:http/http.dart' as http;

abstract class MyContestRepositoryBase {
  Future<MyContestResponse> getJoinedContests(int matchId);
}

class MyContestRepository implements MyContestRepositoryBase {


  @override
  Future<MyContestResponse> getJoinedContests(int matchId) async {
    final response = await http.post(
      Uri.parse('${ApiEndPoints().fantasyBaseUrl}/getJoinedTeams'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'match_id': matchId}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      if (json['success'] == true) {
        return MyContestResponse.fromJson(json);
      }
      throw Exception(json['message'] ?? 'Failed to fetch contests');
    }
    throw Exception('Server error: ${response.statusCode}');
  }
}