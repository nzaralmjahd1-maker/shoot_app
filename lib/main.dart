import 'package:flutter/material.dart';
import 'models/football_models.dart';
import 'screens/admin_login_screen.dart';
import 'screens/match_details_screen.dart';
import 'screens/standings_page.dart';
import 'services/api_service.dart';
import 'services/supabase_sync_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseSyncService.initialize();
  runApp(const ShootApp());
}

class ShootApp extends StatelessWidget {
  const ShootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تسديدة | SHOOT APP',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101510),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF35C759),
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF101510),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const MatchCenterScreen(),
    );
  }
}

class MatchCenterScreen extends StatefulWidget {
  const MatchCenterScreen({super.key});

  @override
  State<MatchCenterScreen> createState() => _MatchCenterScreenState();
}

class _MatchCenterScreenState extends State<MatchCenterScreen> {
  final ApiService _api = ApiService();
  late Future<List<MatchModel>> _matches;
  int _tab = 0;

  @override
  void initState() {
    super.initState();
    _matches = _api.fetchLiveMatches();
  }

  void _refresh() {
    setState(() => _matches = _api.fetchLiveMatches());
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildMatches(),
      const StandingsPage(),
      const AdminLoginScreen(),
    ];
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('تسديدة ⚽', style: TextStyle(fontWeight: FontWeight.bold)),
          actions: [
            IconButton(onPressed: _refresh, icon: const Icon(Icons.refresh), tooltip: 'تحديث'),
          ],
        ),
        body: pages[_tab],
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: (value) => setState(() => _tab = value),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.sports_soccer), label: 'المباريات'),
            NavigationDestination(icon: Icon(Icons.leaderboard), label: 'الترتيب'),
            NavigationDestination(icon: Icon(Icons.admin_panel_settings), label: 'الإدارة'),
          ],
        ),
      ),
    );
  }

  Widget _buildMatches() {
    return FutureBuilder<List<MatchModel>>(
      future: _matches,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('حدث خطأ أثناء تحميل المباريات. تحقق من مفتاح API ثم حاول مجدداً.\n${snapshot.error}',
              textAlign: TextAlign.center),
          ));
        }
        final matches = snapshot.data ?? [];
        if (matches.isEmpty) {
          return Center(child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.sports_soccer, size: 64, color: Color(0xFF35C759)),
              const SizedBox(height: 16),
              const Text('لا توجد مباريات مباشرة حالياً', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(_api.isConfigured
                ? 'اسحب للتحديث أو اضغط زر التحديث.'
                : 'أضف مفتاح API-Football في إعدادات GitHub Actions لتفعيل النتائج المباشرة.',
                textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 16),
              FilledButton.icon(onPressed: _refresh, icon: const Icon(Icons.refresh), label: const Text('تحديث')),
            ]),
          ));
        }
        return RefreshIndicator(
          onRefresh: () async => _refresh(),
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: matches.length,
            itemBuilder: (context, index) {
              final match = matches[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  onTap: () => Navigator.push(context, MaterialPageRoute(
                    builder: (_) => MatchDetailsScreen(match: match))),
                  title: Row(children: [
                    Expanded(child: Text(match.homeTeam, textAlign: TextAlign.center)),
                    Text('${match.homeGoals} - ${match.awayGoals}',
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Expanded(child: Text(match.awayTeam, textAlign: TextAlign.center)),
                  ]),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(match.minute == null ? match.status : '${match.status} • ${match.minute}\'',
                      textAlign: TextAlign.center, style: const TextStyle(color: Colors.greenAccent)),
                  ),
                  trailing: const Icon(Icons.chevron_left),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
