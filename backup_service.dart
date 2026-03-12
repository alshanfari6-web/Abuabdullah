import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

import '../core/app_constants.dart';
import '../models/case_record.dart';
import '../models/criminal_person.dart';

class BackupService {
  Future<String> exportData({required List<CriminalPerson> persons, required List<CaseRecord> cases}) async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(join(dir.path, AppConstants.exportFileName));
    final data = {
      'persons': persons.map((e) => e.toMap()).toList(),
      'cases': cases.map((e) => e.toMap()).toList(),
      'exportedAt': DateTime.now().toIso8601String(),
    };
    await file.writeAsString(const JsonEncoder.withIndent('  ').convert(data));
    return file.path;
  }
}
