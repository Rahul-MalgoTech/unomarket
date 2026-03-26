import 'dart:convert';
import 'package:fantacy11/FantasyModel/UpcomingMatchModel.dart';
import 'package:fantacy11/predictFlow/APIService/Remote/network/ApiEndPoints.dart';
import 'package:http/http.dart' as http;

abstract class MatchRepositoryBase {
  Future<List<ApiMatchModel>> getMatches({int status, int perPage, int page});
}

class MatchRepository implements MatchRepositoryBase {
  static const String _baseUrl = 'http://192.168.0.62:7000/api/v1';
  // http://192.168.0.63:7000/api/v1/product/getMatchesByStatus?status=3
  @override
  Future<List<ApiMatchModel>> getMatches({
    int status = 1,
    int perPage = 10,
    int page = 1,
  }) async {
    final uri = Uri.parse(
      '${ApiEndPoints().fantasyBaseUrl}/getMatchesByStatus?status=$status',
    );
    final response = await http.get(uri);
    print("//////$response");
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print("???????$data");
      if (data['status'] == 'ok') {
        final items = data['response']['items'] as List;
        return items.map((e) => ApiMatchModel.fromJson(e)).toList();
      }
      throw Exception('API error: ${data['status']}');
    }
    throw Exception('HTTP error: ${response.statusCode}');
  }
}