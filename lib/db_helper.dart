import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'diary.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'mydairy.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE diary (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            content TEXT NOT NULL,
            date TEXT NOT NULL,
            imagePath TEXT
          )
        ''');
      },
    );
  }

  static Future<int> insertDiary(Diary diary) async {
    final db = await database;
    return db.insert('diary', diary.toMap());
  }

  static Future<List<Diary>> getDiaries() async {
    final db = await database;
    final data = await db.query('diary', orderBy: 'id DESC');
    return data.map((e) => Diary.fromMap(e)).toList();
  }

  static Future<int> updateDiary(Diary diary) async {
    final db = await database;
    return db.update(
      'diary',
      diary.toMap(),
      where: 'id = ?',
      whereArgs: [diary.id],
    );
  }

  static Future<int> deleteDiary(int id) async {
    final db = await database;
    return db.delete('diary', where: 'id = ?', whereArgs: [id]);
  }
}
