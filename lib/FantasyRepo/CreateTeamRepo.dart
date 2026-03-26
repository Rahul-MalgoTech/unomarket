import 'dart:convert';
import 'package:fantacy11/FantasyModel/CreateTeamModel.dart';
import 'package:fantacy11/predictFlow/APIService/Remote/network/ApiEndPoints.dart';
import 'package:http/http.dart' as http;

abstract class CreateTeamRepositoryBase {
  Future<CreateTeamResponse> createTeam(CreateTeamRequest request);
}

class CreateTeamRepository implements CreateTeamRepositoryBase {
  // Replace with your actual base URL

  @override
  Future<CreateTeamResponse> createTeam(CreateTeamRequest request) async {
    final response = await http.post(
      Uri.parse('${ApiEndPoints().fantasyBaseUrl}/createTeam'),
      headers: {
        'Content-Type': 'application/json',
        // Add auth token if needed:
        // 'Authorization': 'Bearer $token',
      },
      body: jsonEncode(request.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      if (json['success'] == true) {
        return CreateTeamResponse.fromJson(json);
      }
      throw Exception(json['message'] ?? 'Failed to create team');
    }
    throw Exception('Server error: ${response.statusCode}');
  }
}