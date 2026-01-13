import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'galeria.db');

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE imagenes(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        titulo TEXT,
        imageUrl TEXT,
        autor TEXT
      )
    ''');

    // 👇 INSERTAMOS 15 REGISTROS
    for (int i = 1; i <= 15; i++) {
      await db.insert('imagenes', {
        'titulo': 'Imagen $i',
        'imageUrl': 'https://picsum.photos/seed/$i/300/200',
        'autor': 'EPV-7',
      });
    }
  }
}
