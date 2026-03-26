import 'dart:convert';
import 'package:fantacy11/FantasyModel/JoinContestModel.dart';
import 'package:fantacy11/predictFlow/APIService/Remote/network/ApiEndPoints.dart';
import 'package:http/http.dart' as http;

abstract class JoinContestRepositoryBase {
  Future<JoinContestResponse> joinContest(JoinContestRequest request);
}

class JoinContestRepository implements JoinContestRepositoryBase {

  @override
  Future<JoinContestResponse> joinContest(JoinContestRequest request) async {

    print("dscds");
    final response = await http.post(
      Uri.parse('${ApiEndPoints().fantasyBaseUrl}/joinContest'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(request.toJson()),
    );
    print("????${response.body}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      if (json['success'] == true) {
        return JoinContestResponse.fromJson(json);
      }
      if (json['success'] == false) {
        print("already joined");
        return JoinContestResponse.fromJson(json);
      }
      throw Exception(json['message'] ?? 'Failed to join contest');
    }
    throw Exception('Server error: ${response.statusCode}');
  }
}