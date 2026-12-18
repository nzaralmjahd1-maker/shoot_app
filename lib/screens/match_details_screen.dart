import 'package:flutter/material.dart';
import '../models/football_models.dart';

class MatchDetailsScreen extends StatelessWidget {
  const MatchDetailsScreen({super.key, required this.match});
  final MatchModel match;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تفاصيل المباراة')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(match.status, style: const TextStyle(color: Colors.greenAccent)),
            const SizedBox(height: 24),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              Expanded(child: Text(match.homeTeam, textAlign: TextAlign.center)),
              Text('${match.homeGoals} - ${match.awayGoals}',
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              Expanded(child: Text(match.awayTeam, textAlign: TextAlign.center)),
            ]),
            const SizedBox(height: 20),
            if (match.minute != null) Text('الدقيقة ${match.minute}'),
            const SizedBox(height: 20),
            const Text('ستظهر أحداث المباراة والتشكيلات والإحصائيات عند تفعيل مصدر البيانات.',
              textAlign: TextAlign.center, style: TextStyle(color: Colors.white60)),
          ]),
        ),
      ),
    );
  }
}
