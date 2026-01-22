import 'package:blog_app/core/model/postModel.dart';
import 'package:blog_app/core/model/users_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();
  static Future<Database?> get database async {
    if (_database != null) return _database;
    _database = await _initDatabase();
    return _database;
  }

  static Future<Database> _initDatabase() async {
    final String path = join(await getDatabasesPath(), 'blog_app.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  static Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE Favorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        postId INTEGER
      ),
      create table users{
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        email TEXT,
        phone TEXT,
        password TEXT
      }
    ''');
  }

  static Future<void> insertFavorite(int postId) async {
    final db = await database;
    await db?.insert('Favorites', {'postId': postId});
  }

  static Future<List<int>> getFavorites() async {
    final db = await database;
    final List<int>? indexes = await db
        ?.query('Favorites')
        .then((value) => value?.map((e) => e['postId'] as int).toList() ?? []);
    if (indexes == null) return [];
    return indexes;
  }

  static Future<void> deleteFavorite(int postId) async {
    final db = await database;
    await db?.delete("Favorites", where: "postId = ?", whereArgs: [postId]);
  }

  static Future<void> insertUser(UsersModel user) async {
    final db = await database;
    await db?.insert('users', user.toJson());
  }

  static Future<int> getUser(String email, String password) async {
    final db = await database;
    final List<Map<String, dynamic>>? result = await db?.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    if (result == null || result.isEmpty) return 0;
    return result.first['id'] as int;
  }

  static Future<bool> login(String email, String password) async {
    final db = await database;
    final List<Map<String, dynamic>>? result = await db?.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    return result != null && result.isNotEmpty;
  }
}
