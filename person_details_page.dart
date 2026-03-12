import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/criminal_person.dart';
import '../widgets/app_header.dart';
import '../widgets/person_avatar.dart';

class PersonDetailsPage extends StatelessWidget {
  final CriminalPerson person;
  const PersonDetailsPage({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    final mapUrl = person.latitude.isNotEmpty && person.longitude.isNotEmpty
        ? 'https://maps.google.com/?q=${person.latitude},${person.longitude}'
        : null;
    return Scaffold(
      appBar: const AppHeader(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('تفاصيل الشخص', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Center(child: PersonAvatar(path: person.imagePath, radius: 50)),
          const SizedBox(height: 16),
          _section('البيانات الأساسية', {
            'الاسم': person.fullName,
            'رقم الملف': person.fileNumber,
            'اللقب': person.alias,
            'رقم البطاقة': person.nationalId,
            'رقم الجواز': person.passportNumber,
            'الجنسية': person.nationality,
            'تاريخ الميلاد': person.birthDate,
            'الهاتف': person.phone,
            'الحالة': person.status,
            'الخطورة': person.riskLevel,
          }),
          _section('بيانات جنائية', {
            'نوع الجريمة': person.crimeType,
            'الأسلوب الجرمي': person.modusOperandi,
            'السوابق': person.priorRecords,
            'آخر قضية': person.lastCaseDate,
          }),
          _section('علامات وصفية', {
            'العلامات المميزة': person.marks,
            'الوشم': person.tattoo,
            'الندوب': person.scars,
            'العاهة': person.disability,
            'الطول': person.height,
            'الوزن': person.weight,
            'لون العين': person.eyeColor,
            'لون الشعر': person.hairColor,
          }),
          _section('موقع ومركبات', {
            'العنوان': person.address,
            'Latitude': person.latitude,
            'Longitude': person.longitude,
            'آخر موقع معروف': person.lastKnownLocation,
            'المركبة': person.vehicle,
            'رقم المركبة': person.vehiclePlate,
            'الشركاء': person.associates,
          }),
          if (mapUrl != null)
            Card(
              child: ListTile(
                leading: const Icon(Icons.map_outlined),
                title: const Text('فتح الموقع على الخريطة'),
                subtitle: Text(mapUrl),
                onTap: () => launchUrl(Uri.parse(mapUrl), mode: LaunchMode.externalApplication),
              ),
            ),
          if (person.notes.isNotEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('ملاحظات', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(person.notes),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _section(String title, Map<String, String> items) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            ...items.entries.map((e) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text('${e.key}: ${e.value.isEmpty ? '—' : e.value}'),
                )),
          ],
        ),
      ),
    );
  }
}
