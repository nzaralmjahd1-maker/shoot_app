import 'package:flutter/material.dart';
import '../models/football_models.dart';
import '../services/supabase_sync_service.dart';

class StandingsPage extends StatefulWidget {
  const StandingsPage({super.key});

  @override
  State<StandingsPage> createState() => _StandingsPageState();
}

class _StandingsPageState extends State<StandingsPage> {
  late Future<List<StandingModel>> _standings;

  @override
  void initState() {
    super.initState();
    _standings = _loadStandings();
  }

  Future<List<StandingModel>> _loadStandings() async {
    final client = SupabaseSyncService.client;
    if (client == null) return [];
    final rows = await client
        .from('standings')
        .select()
        .order('position', ascending: true);
    return (rows as List)
        .map((row) => StandingModel.fromJson(row as Map<String, dynamic>))
        .toList();
  }

  Future<void> _refresh() async {
    setState(() => _standings = _loadStandings());
    await _standings;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ترتيب الدوري'),
        actions: [
          IconButton(
            onPressed: _refresh,
            icon: const Icon(Icons.refresh),
            tooltip: 'تحديث الترتيب',
          ),
        ],
      ),
      body: FutureBuilder<List<StandingModel>>(
        future: _standings,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return _message(
              'تعذر تحميل الترتيب. تأكد من إعداد Supabase وتشغيل ملف schema.sql.',
              action: true,
            );
          }
          final teams = snapshot.data ?? [];
          if (teams.isEmpty) {
            return _message(
              SupabaseSyncService.isConfigured
                  ? 'لا توجد بيانات ترتيب حالياً. أضف ترتيب الدوري إلى جدول standings في Supabase.'
                  : 'صفحة الترتيب جاهزة، لكن يلزم ربط Supabase وإضافة بيانات الدوري لعرض الفرق.',
            );
          }
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    child: Row(
                      children: const [
                        SizedBox(width: 34, child: Text('#', textAlign: TextAlign.center)),
                        Expanded(flex: 4, child: Text('الفريق')),
                        Expanded(child: Text('لعب', textAlign: TextAlign.center)),
                        Expanded(child: Text('فاز', textAlign: TextAlign.center)),
                        Expanded(child: Text('تعادل', textAlign: TextAlign.center)),
                        Expanded(child: Text('خسر', textAlign: TextAlign.center)),
                        Expanded(child: Text('نقاط', textAlign: TextAlign.center)),
                      ],
                    ),
                  ),
                ),
                ...teams.map((team) => Card(
                  margin: const EdgeInsets.only(top: 6),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 34,
                          child: Text(
                            '\u0024{team.position}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Expanded(
                          flex: 4,
                          child: Text(
                            team.teamName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        Expanded(child: Text('\u0024{team.played}', textAlign: TextAlign.center)),
                        Expanded(child: Text('\u0024{team.won}', textAlign: TextAlign.center)),
                        Expanded(child: Text('\u0024{team.drawn}', textAlign: TextAlign.center)),
                        Expanded(child: Text('\u0024{team.lost}', textAlign: TextAlign.center)),
                        Expanded(
                          child: Text(
                            '\u0024{team.points}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.greenAccent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _message(String message, {bool action = false}) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.leaderboard, size: 58, color: Colors.greenAccent),
            const SizedBox(height: 16),
            Text(message, textAlign: TextAlign.center),
            if (action) ...[
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _refresh,
                icon: const Icon(Icons.refresh),
                label: const Text('إعادة المحاولة'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
