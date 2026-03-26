import 'dart:convert';
import 'package:fantacy11/FantasyModel/MatchDetailModel.dart';
import 'package:fantacy11/predictFlow/APIService/Remote/network/ApiEndPoints.dart';
import 'package:http/http.dart' as http;

abstract class MatchDetailRepositoryBase {
  Future<MatchDetailModel> getMatchById(int matchId);
}

class MatchDetailRepository implements MatchDetailRepositoryBase {

  @override
  Future<MatchDetailModel> getMatchById(int matchId) async {
    final uri = Uri.parse('${ApiEndPoints().fantasyBaseUrl}/getMatchById');
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'matchId': matchId}),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      if (json['success'] == true) {
        return MatchDetailModel.fromJson(json);
      }
      throw Exception('API error: ${json['message']}');
    }
    throw Exception('HTTP ${response.statusCode}');
  }
}