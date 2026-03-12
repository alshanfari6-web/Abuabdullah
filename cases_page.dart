import 'package:flutter/material.dart';

import '../data/database_service.dart';
import '../models/case_record.dart';
import '../widgets/app_header.dart';
import 'case_form_page.dart';

class CasesPage extends StatefulWidget {
  const CasesPage({super.key});

  @override
  State<CasesPage> createState() => _CasesPageState();
}

class _CasesPageState extends State<CasesPage> {
  List<CaseRecord> cases = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    cases = await DatabaseService.instance.getCases();
    setState(() {});
  }

  Future<void> remove(int id) async {
    await DatabaseService.instance.deleteCase(id);
    await load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => const CaseFormPage()));
          await load();
        },
        icon: const Icon(Icons.add),
        label: const Text('إضافة قضية'),
      ),
      body: cases.isEmpty
          ? const Center(child: Text('لا توجد قضايا'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: cases.length,
              itemBuilder: (_, i) {
                final c = cases[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(c.title),
                    subtitle: Text('${c.caseNumber} • ${c.type} • ${c.status}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => remove(c.id!),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
