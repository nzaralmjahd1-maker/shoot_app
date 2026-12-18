import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/football_models.dart';

class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();
  final http.Client _client;
  static const String _apiKey = String.fromEnvironment('API_FOOTBALL_KEY');
  static const String _baseUrl = 'https://v3.football.api-sports.io';
  bool get isConfigured => _apiKey.isNotEmpty;

  Future<List<MatchModel>> fetchLiveMatches() async {
    if (!isConfigured) return [];
    final response = await _client.get(
      Uri.parse('$_baseUrl/fixtures?live=all'),
      headers: {'x-apisports-key': _apiKey},
    ).timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) {
      throw Exception('تعذر جلب المباريات (${response.statusCode})');
    }
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final items = (body['response'] as List? ?? []);
    return items.map((item) {
      final fixture = item['fixture'] as Map<String, dynamic>;
      final teams = item['teams'] as Map<String, dynamic>;
      final goals = item['goals'] as Map<String, dynamic>;
      final home = teams['home'] as Map<String, dynamic>;
      final away = teams['away'] as Map<String, dynamic>;
      final status = fixture['status'] as Map<String, dynamic>;
      return MatchModel(
        id: fixture['id'] as int,
        homeTeam: home['name']?.toString() ?? 'Home',
        awayTeam: away['name']?.toString() ?? 'Away',
        homeGoals: (goals['home'] as num?)?.toInt() ?? 0,
        awayGoals: (goals['away'] as num?)?.toInt() ?? 0,
        status: status['short']?.toString() ?? 'LIVE',
        minute: (status['elapsed'] as num?)?.toInt(),
        homeLogo: home['logo']?.toString(),
        awayLogo: away['logo']?.toString(),
        kickoffUtc: DateTime.tryParse(fixture['date']?.toString() ?? ''),
      );
    }).toList();
  }
}
