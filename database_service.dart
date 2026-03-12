import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../core/app_constants.dart';
import '../models/case_record.dart';
import '../models/criminal_person.dart';

class DatabaseService {
  DatabaseService._();
  static final DatabaseService instance = DatabaseService._();
  Database? _db;

  Future<void> init() async {
    if (_db != null) return;
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, AppConstants.localDbName);
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE persons(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            fileNumber TEXT,
            fullName TEXT,
            alias TEXT,
            nationalId TEXT,
            passportNumber TEXT,
            nationality TEXT,
            birthDate TEXT,
            phone TEXT,
            address TEXT,
            latitude TEXT,
            longitude TEXT,
            lastKnownLocation TEXT,
            crimeType TEXT,
            modusOperandi TEXT,
            riskLevel TEXT,
            status TEXT,
            marks TEXT,
            tattoo TEXT,
            scars TEXT,
            disability TEXT,
            height TEXT,
            weight TEXT,
            eyeColor TEXT,
            hairColor TEXT,
            vehicle TEXT,
            vehiclePlate TEXT,
            associates TEXT,
            priorRecords TEXT,
            lastCaseDate TEXT,
            notes TEXT,
            imagePath TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE cases(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            caseNumber TEXT,
            title TEXT,
            type TEXT,
            date TEXT,
            status TEXT,
            location TEXT,
            relatedPersonIds TEXT,
            summary TEXT
          )
        ''');
      },
    );
  }

  Database get db => _db!;

  Future<List<CriminalPerson>> getPersons() async {
    final items = await db.query('persons', orderBy: 'id DESC');
    return items.map(CriminalPerson.fromMap).toList();
  }

  Future<int> insertPerson(CriminalPerson person) async => db.insert('persons', person.toMap());
  Future<int> updatePerson(CriminalPerson person) async => db.update('persons', person.toMap(), where: 'id = ?', whereArgs: [person.id]);
  Future<int> deletePerson(int id) async => db.delete('persons', where: 'id = ?', whereArgs: [id]);

  Future<List<CaseRecord>> getCases() async {
    final items = await db.query('cases', orderBy: 'id DESC');
    return items.map(CaseRecord.fromMap).toList();
  }

  Future<int> insertCase(CaseRecord record) async => db.insert('cases', record.toMap());
  Future<int> deleteCase(int id) async => db.delete('cases', where: 'id = ?', whereArgs: [id]);
}
