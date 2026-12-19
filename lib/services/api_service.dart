import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/football_models.dart';
import 'supabase_sync_service.dart';

class ApiService {
  bool get isConfigured => SupabaseSyncService.client != null;

  Future<List<MatchModel>> fetchLiveMatches() async {
    final client = SupabaseSyncService.client;
    if (client == null) {
      throw Exception('خدمة Supabase غير مهيأة. تحقق من إعدادات التطبيق.');
    }

    final result = await client.functions.invoke('live-matches');
    if (result.status < 200 || result.status >= 300) {
      throw Exception('تعذر جلب المباريات (' + result.status.toString() + ')');
    }

    final data = result.data;
    if (data is! Map) {
      throw Exception('استجابة المباريات غير صالحة');
    }
    final items = (data['matches'] as List? ?? const []);
    return items
        .map((item) => MatchModel.fromJson(
              Map<String, dynamic>.from(item as Map),
            ))
        .toList();
  }
}
