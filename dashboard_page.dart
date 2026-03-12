import 'package:flutter/material.dart';

import '../data/database_service.dart';
import '../models/case_record.dart';
import '../models/criminal_person.dart';
import '../widgets/app_header.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  List<CriminalPerson> persons = [];
  List<CaseRecord> cases = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    persons = await DatabaseService.instance.getPersons();
    cases = await DatabaseService.instance.getCases();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final wanted = persons.where((e) => e.status == 'مطلوب').length;
    final highRisk = persons.where((e) => e.riskLevel == 'عالٍ').length;
    return Scaffold(
      appBar: const AppHeader(),
      body: RefreshIndicator(
        onRefresh: load,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('لوحة التحكم', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _stat('إجمالي الأشخاص', persons.length.toString(), Icons.people),
                _stat('مطلوبون', wanted.toString(), Icons.warning_amber_rounded),
                _stat('عالي الخطورة', highRisk.toString(), Icons.shield),
                _stat('القضايا', cases.length.toString(), Icons.folder_copy),
              ],
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('وضع التشغيل', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    SizedBox(height: 10),
                    Text('هذا التطبيق يعمل محليًا بدون إنترنت، ويخزن البيانات داخل الجهاز باستخدام SQLite.'),
                    SizedBox(height: 8),
                    Text('يمكن لاحقًا إضافة تشفير محلي، بصمة، أو مزامنة داخلية عند الحاجة.'),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _stat(String title, String value, IconData icon) {
    return SizedBox(
      width: 170,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon),
              const SizedBox(height: 12),
              Text(value, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(title),
            ],
          ),
        ),
      ),
    );
  }
}
