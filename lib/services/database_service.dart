// services/database_service.dart
import 'package:dawaa_remind/modals/medicine_modal.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';


class DatabaseService {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'medicine.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE medicines(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            times TEXT,
            taken INTEGER
          )
        ''');
      },
    );
  }

  Future<void> insertMedicine(MedicineModel medicine) async {
    final db = await database;
    await db.insert('medicines', medicine.toMap());
  }

  Future<List<MedicineModel>> getMedicines() async {
    final db = await database;
    final result = await db.query('medicines');
    return result.map((e) => MedicineModel.fromMap(e)).toList();
  }

  //
  Future<void> updateStatus(int id, String status) async {
  final db = await database;
  await db.update(
    'medicines',
    {'status': status},
    where: 'id = ?',
    whereArgs: [id],
  );
}


  
}

