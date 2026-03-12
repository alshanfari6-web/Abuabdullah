import 'package:flutter/material.dart';

import '../data/database_service.dart';
import '../models/criminal_person.dart';
import '../widgets/app_header.dart';
import '../widgets/person_avatar.dart';
import 'person_details_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<CriminalPerson> all = [];
  List<CriminalPerson> results = [];
  String type = 'name';
  final controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    all = await DatabaseService.instance.getPersons();
    results = all;
    setState(() {});
  }

  void runSearch(String q) {
    final text = q.trim().toLowerCase();
    if (text.isEmpty) {
      results = all;
    } else {
      results = all.where((p) {
        switch (type) {
          case 'nationalId':
            return p.nationalId.toLowerCase().contains(text);
          case 'passport':
            return p.passportNumber.toLowerCase().contains(text);
          default:
            return p.fullName.toLowerCase().contains(text) || p.alias.toLowerCase().contains(text);
        }
      }).toList();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: type,
              items: const [
                DropdownMenuItem(value: 'name', child: Text('الاسم / اللقب')),
                DropdownMenuItem(value: 'nationalId', child: Text('رقم البطاقة')),
                DropdownMenuItem(value: 'passport', child: Text('رقم الجواز')),
              ],
              onChanged: (v) {
                type = v!;
                runSearch(controller.text);
              },
              decoration: const InputDecoration(labelText: 'نوع البحث'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              onChanged: runSearch,
              decoration: const InputDecoration(
                labelText: 'اكتب قيمة البحث',
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: results.isEmpty
                  ? const Center(child: Text('لا توجد نتائج'))
                  : ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (_, i) {
                        final p = results[i];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading: PersonAvatar(path: p.imagePath),
                            title: Text(p.fullName),
                            subtitle: Text('${p.nationalId} • ${p.passportNumber}'),
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PersonDetailsPage(person: p))),
                          ),
                        );
                      },
                    ),
            )
          ],
        ),
      ),
    );
  }
}
