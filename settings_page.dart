import 'package:flutter/material.dart';

import '../data/backup_service.dart';
import '../data/database_service.dart';
import '../widgets/app_header.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String? exportPath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.download_outlined),
              title: const Text('تصدير قاعدة البيانات JSON'),
              subtitle: Text(exportPath ?? 'لم يتم التصدير بعد'),
              onTap: () async {
                final persons = await DatabaseService.instance.getPersons();
                final cases = await DatabaseService.instance.getCases();
                final path = await BackupService().exportData(persons: persons, cases: cases);
                setState(() => exportPath = path);
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('تم التصدير إلى: $path')));
              },
            ),
          ),
          const SizedBox(height: 8),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('النسخة الحالية تعمل بدون إنترنت. يمكن لاحقًا إضافة كلمة مرور قابلة للتغيير، تشفير محلي، بصمة، ونسخ احتياطي موسع.'),
            ),
          )
        ],
      ),
    );
  }
}
