import 'package:flutter/material.dart';

class AdminLoginScreen extends StatelessWidget {
  const AdminLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('دخول الإدارة')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('لوحة الإدارة تحتاج إعداد حسابات المشرفين وسياسات الصلاحيات في Supabase قبل تفعيل الدخول.',
            textAlign: TextAlign.center, style: TextStyle(color: Colors.white70)),
        ),
      ),
    );
  }
}
