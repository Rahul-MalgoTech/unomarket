import 'dart:convert';
import 'package:fantacy11/FantasyModel/SquadModel.dart';
import 'package:fantacy11/predictFlow/APIService/Remote/network/ApiEndPoints.dart';
import 'package:http/http.dart' as http;

abstract class SquadRepositoryBase {
  Future<SquadResponse> getSquads({required int matchId});
}

class SquadRepository implements SquadRepositoryBase {

  @override
  Future<SquadResponse> getSquads({required int matchId}) async {
    final uri = Uri.parse('${ApiEndPoints().fantasyBaseUrl}/getMatchSquads');
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'matchId': matchId}),
    );
    if (response.statusCode == 200) {
      return SquadResponse.fromJson(jsonDecode(response.body));
    }
    throw Exception('Failed to load squads: ${response.statusCode}');
  }
}