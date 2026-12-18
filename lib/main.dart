import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ShootApp());
}

class ShootApp extends StatelessWidget {
  const ShootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تسديدة | SHOOT APP',
      debugShowCheckedModeBanner: false,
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
      home: const ShootHomePage(),
    );
  }
}

class ShootHomePage extends StatelessWidget {
  const ShootHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'تسديدة ⚽',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.sports_soccer, size: 72, color: Color(0xFF35C759)),
              SizedBox(height: 16),
              Text(
                'مرحباً بك في تسديدة',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'تطبيق متابعة مباريات كرة القدم',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
