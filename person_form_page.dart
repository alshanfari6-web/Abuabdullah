import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

import '../data/database_service.dart';
import '../models/criminal_person.dart';
import '../widgets/app_header.dart';

class PersonFormPage extends StatefulWidget {
  const PersonFormPage({super.key});

  @override
  State<PersonFormPage> createState() => _PersonFormPageState();
}

class _PersonFormPageState extends State<PersonFormPage> {
  CriminalPerson person = CriminalPerson.empty();
  final formKey = GlobalKey<FormState>();

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (file == null) return;
    final dir = await getApplicationDocumentsDirectory();
    final name = '${DateTime.now().millisecondsSinceEpoch}_${file.name}';
    final saved = await File(file.path).copy(join(dir.path, name));
    setState(() => person = person.copyWith(imagePath: saved.path));
  }

  Future<void> save() async {
    if (!formKey.currentState!.validate()) return;
    await DatabaseService.instance.insertPerson(person);
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('إضافة شخص', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 42,
                    backgroundImage: person.imagePath.isNotEmpty ? FileImage(File(person.imagePath)) : null,
                    child: person.imagePath.isEmpty ? const Icon(Icons.person, size: 40) : null,
                  ),
                  TextButton.icon(onPressed: pickImage, icon: const Icon(Icons.image_outlined), label: const Text('اختيار صورة')),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _field('رقم الملف', person.fileNumber, (v) => person = person.copyWith(fileNumber: v), required: true),
                _field('الاسم الكامل', person.fullName, (v) => person = person.copyWith(fullName: v), required: true),
                _field('اللقب', person.alias, (v) => person = person.copyWith(alias: v)),
                _field('رقم البطاقة', person.nationalId, (v) => person = person.copyWith(nationalId: v), required: true),
                _field('رقم الجواز', person.passportNumber, (v) => person = person.copyWith(passportNumber: v)),
                _field('الجنسية', person.nationality, (v) => person = person.copyWith(nationality: v)),
                _field('تاريخ الميلاد', person.birthDate, (v) => person = person.copyWith(birthDate: v)),
                _field('الهاتف', person.phone, (v) => person = person.copyWith(phone: v)),
                _field('العنوان', person.address, (v) => person = person.copyWith(address: v), wide: true),
                _field('Latitude', person.latitude, (v) => person = person.copyWith(latitude: v)),
                _field('Longitude', person.longitude, (v) => person = person.copyWith(longitude: v)),
                _field('آخر موقع معروف', person.lastKnownLocation, (v) => person = person.copyWith(lastKnownLocation: v), wide: true),
                _field('نوع الجريمة', person.crimeType, (v) => person = person.copyWith(crimeType: v)),
                _field('الأسلوب الجرمي', person.modusOperandi, (v) => person = person.copyWith(modusOperandi: v), wide: true, maxLines: 3),
                _field('العلامات المميزة', person.marks, (v) => person = person.copyWith(marks: v), wide: true),
                _field('الوشم', person.tattoo, (v) => person = person.copyWith(tattoo: v)),
                _field('الندوب', person.scars, (v) => person = person.copyWith(scars: v)),
                _field('العاهة', person.disability, (v) => person = person.copyWith(disability: v)),
                _field('الطول', person.height, (v) => person = person.copyWith(height: v)),
                _field('الوزن', person.weight, (v) => person = person.copyWith(weight: v)),
                _field('لون العين', person.eyeColor, (v) => person = person.copyWith(eyeColor: v)),
                _field('لون الشعر', person.hairColor, (v) => person = person.copyWith(hairColor: v)),
                _field('المركبة', person.vehicle, (v) => person = person.copyWith(vehicle: v)),
                _field('رقم المركبة', person.vehiclePlate, (v) => person = person.copyWith(vehiclePlate: v)),
                _field('الشركاء / الارتباطات', person.associates, (v) => person = person.copyWith(associates: v), wide: true),
                _field('عدد السوابق', person.priorRecords, (v) => person = person.copyWith(priorRecords: v)),
                _field('آخر قضية', person.lastCaseDate, (v) => person = person.copyWith(lastCaseDate: v)),
                _field('ملاحظات', person.notes, (v) => person = person.copyWith(notes: v), wide: true, maxLines: 4),
              ],
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: person.riskLevel,
              items: const [
                DropdownMenuItem(value: 'عالٍ', child: Text('عالٍ')),
                DropdownMenuItem(value: 'متوسط', child: Text('متوسط')),
                DropdownMenuItem(value: 'منخفض', child: Text('منخفض')),
              ],
              onChanged: (v) => setState(() => person = person.copyWith(riskLevel: v)),
              decoration: const InputDecoration(labelText: 'الخطورة'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: person.status,
              items: const [
                DropdownMenuItem(value: 'مطلوب', child: Text('مطلوب')),
                DropdownMenuItem(value: 'موقوف', child: Text('موقوف')),
                DropdownMenuItem(value: 'مراقبة', child: Text('مراقبة')),
              ],
              onChanged: (v) => setState(() => person = person.copyWith(status: v)),
              decoration: const InputDecoration(labelText: 'الحالة'),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(onPressed: save, icon: const Icon(Icons.save), label: const Text('حفظ')),
          ],
        ),
      ),
    );
  }

  Widget _field(String label, String value, Function(String) onChanged, {bool wide = false, bool required = false, int maxLines = 1}) {
    return SizedBox(
      width: wide ? 700 : 320,
      child: TextFormField(
        initialValue: value,
        maxLines: maxLines,
        validator: required ? (v) => (v == null || v.trim().isEmpty) ? 'مطلوب' : null : null,
        onChanged: onChanged,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}
