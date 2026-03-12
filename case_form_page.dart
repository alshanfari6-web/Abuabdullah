import 'package:flutter/material.dart';

import '../data/database_service.dart';
import '../models/case_record.dart';
import '../widgets/app_header.dart';

class CaseFormPage extends StatefulWidget {
  const CaseFormPage({super.key});

  @override
  State<CaseFormPage> createState() => _CaseFormPageState();
}

class _CaseFormPageState extends State<CaseFormPage> {
  final _formKey = GlobalKey<FormState>();
  CaseRecord record = const CaseRecord(
    caseNumber: '',
    title: '',
    type: '',
    date: '',
    status: 'قيد التحري',
    location: '',
    relatedPersonIds: '',
    summary: '',
  );

  Future<void> save() async {
    if (!_formKey.currentState!.validate()) return;
    await DatabaseService.instance.insertCase(record);
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('إضافة قضية', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            TextFormField(decoration: const InputDecoration(labelText: 'رقم القضية'), validator: _req, onChanged: (v) => record = record.copyWith(caseNumber: v)),
            const SizedBox(height: 12),
            TextFormField(decoration: const InputDecoration(labelText: 'عنوان القضية'), validator: _req, onChanged: (v) => record = record.copyWith(title: v)),
            const SizedBox(height: 12),
            TextFormField(decoration: const InputDecoration(labelText: 'نوع القضية'), onChanged: (v) => record = record.copyWith(type: v)),
            const SizedBox(height: 12),
            TextFormField(decoration: const InputDecoration(labelText: 'التاريخ'), onChanged: (v) => record = record.copyWith(date: v)),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: record.status,
              items: const [
                DropdownMenuItem(value: 'قيد التحري', child: Text('قيد التحري')),
                DropdownMenuItem(value: 'مكتملة', child: Text('مكتملة')),
                DropdownMenuItem(value: 'محالة', child: Text('محالة')),
              ],
              onChanged: (v) => record = record.copyWith(status: v),
              decoration: const InputDecoration(labelText: 'الحالة'),
            ),
            const SizedBox(height: 12),
            TextFormField(decoration: const InputDecoration(labelText: 'الموقع'), onChanged: (v) => record = record.copyWith(location: v)),
            const SizedBox(height: 12),
            TextFormField(decoration: const InputDecoration(labelText: 'أرقام الأشخاص المرتبطين'), onChanged: (v) => record = record.copyWith(relatedPersonIds: v)),
            const SizedBox(height: 12),
            TextFormField(maxLines: 4, decoration: const InputDecoration(labelText: 'الملخص'), onChanged: (v) => record = record.copyWith(summary: v)),
            const SizedBox(height: 18),
            FilledButton.icon(onPressed: save, icon: const Icon(Icons.save), label: const Text('حفظ القضية')),
          ],
        ),
      ),
    );
  }

  String? _req(String? value) => (value == null || value.trim().isEmpty) ? 'مطلوب' : null;
}
