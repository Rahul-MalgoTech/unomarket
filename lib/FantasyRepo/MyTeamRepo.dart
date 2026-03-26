import 'dart:convert';
import 'package:fantacy11/FantasyModel/MyTeamModel.dart';
import 'package:fantacy11/predictFlow/APIService/Remote/network/ApiEndPoints.dart';
import 'package:http/http.dart' as http;

abstract class MyTeamRepositoryBase {
  Future<MyTeamResponse> getMyTeams(int matchId);
}

class MyTeamRepository implements MyTeamRepositoryBase {

  @override
  Future<MyTeamResponse> getMyTeams(int matchId) async {
    final response = await http.post(
      Uri.parse('${ApiEndPoints().fantasyBaseUrl}/getMyTeams'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'matchId': matchId}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {

      print("??????????${response.body}");
      final json = jsonDecode(response.body) as Map<String, dynamic>;

      if (json['success'] == true) {
        return MyTeamResponse.fromJson(json);
      }
      throw Exception(json['message'] ?? 'Failed to fetch teams');
    }
    throw Exception('Server error: ${response.statusCode}');
  }
}