import 'package:flutter/material.dart';

import '../data/database_service.dart';
import '../models/criminal_person.dart';
import '../widgets/app_header.dart';
import '../widgets/person_avatar.dart';
import 'person_details_page.dart';
import 'person_form_page.dart';

class PersonsPage extends StatefulWidget {
  const PersonsPage({super.key});

  @override
  State<PersonsPage> createState() => _PersonsPageState();
}

class _PersonsPageState extends State<PersonsPage> {
  List<CriminalPerson> persons = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    persons = await DatabaseService.instance.getPersons();
    setState(() {});
  }

  Future<void> remove(int id) async {
    await DatabaseService.instance.deletePerson(id);
    await load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => const PersonFormPage()));
          await load();
        },
        icon: const Icon(Icons.add),
        label: const Text('إضافة'),
      ),
      body: RefreshIndicator(
        onRefresh: load,
        child: persons.isEmpty
            ? const Center(child: Text('لا توجد سجلات حتى الآن'))
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: persons.length,
                itemBuilder: (_, i) {
                  final p = persons[i];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: PersonAvatar(path: p.imagePath),
                      title: Text(p.fullName),
                      subtitle: Text('${p.alias} • ${p.nationalId} • ${p.status}'),
                      onTap: () async {
                        await Navigator.push(context, MaterialPageRoute(builder: (_) => PersonDetailsPage(person: p)));
                        await load();
                      },
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => remove(p.id!),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
