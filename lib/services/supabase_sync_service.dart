import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseSyncService {
  // Public project settings are included as fallbacks so the app remains
  // configured even when a CI build omits --dart-define values.
  static const String _defaultUrl =
      'https://lzddovqyznsosvulokuo.supabase.co';
  static const String _defaultPublishableKey =
      'sb_publishable_6X3rQ_uStM9xajytWK1ymQ_aQTGAg3I';

  static const String _url = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: _defaultUrl,
  );
  static const String _anonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: _defaultPublishableKey,
  );

  static bool get isConfigured => _url.isNotEmpty && _anonKey.isNotEmpty;

  static Future<void> initialize() async {
    if (!isConfigured) return;
    await Supabase.initialize(url: _url, anonKey: _anonKey);
  }

  static SupabaseClient? get client =>
      isConfigured ? Supabase.instance.client : null;
}
