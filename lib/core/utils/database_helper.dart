import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  /// singlton class
  static final DatabaseHelper _databaseHelper = DatabaseHelper._internal();

  factory DatabaseHelper() => _databaseHelper;

  static Database? _db;

  DatabaseHelper._internal();
  /// check db is null or not
  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'item.db');

    return await openDatabase(path, onCreate: _onCreate, version: 1);
  }

  Future _onCreate(Database db , int version) async {
    await db.execute('''
      CREATE TABLE items(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        description TEXT,
        price REAL
      )
    ''');
  }

  /// insert items into table items
  Future<int> insertItem(Map<String,dynamic> item) async {
    final db = await database;
    return await db.insert("items", item);
  }
  /// get items from items table
  Future<List<Map<String,dynamic>>> getItems() async {
    final db = await database;
    return await db.query("items");
  }
  /// update
  Future<int> updateItem(Map<String,dynamic> item) async {
    final db = await database;
    return await db.update("items", item, where: "id = ?", whereArgs: [item["id"]]);
  }
  ///delete
  Future<int> deleteItem(int id) async{
    final db = await database;
    return await db.delete("items",where: "id = ?", whereArgs: [id] );
  }
  
}
