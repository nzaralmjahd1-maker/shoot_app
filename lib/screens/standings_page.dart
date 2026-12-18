import 'package:flutter/material.dart';

class StandingsPage extends StatelessWidget {
  const StandingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ترتيب الدوري')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('سيظهر ترتيب الفرق هنا بعد ربط قاعدة بيانات Supabase أو مزود بيانات الدوري.',
            textAlign: TextAlign.center, style: TextStyle(color: Colors.white70)),
        ),
      ),
    );
  }
}
