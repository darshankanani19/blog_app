import 'package:blog_app/core/model/post_comment_model.dart';
import 'package:blog_app/core/model/post_model.dart';
import 'package:blog_app/core/model/users_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();
  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    try {
      final databasesPath = await getDatabasesPath();
      final String path = join(databasesPath, 'blog_app.db');

      return await openDatabase(
        path,
        version: 3,
        onCreate: _onCreate,
        onUpgrade: _onUpgrade,
        onOpen: (db) => print("Database Opened at: $path"),
      );
    } catch (e) {
      print("Database initialization error: $e");
      rethrow;
    }
  }

  static Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE Favorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER,
        postId INTEGER
      )
    ''');
    await db.execute('''
      CREATE TABLE Posts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER,
        title TEXT,
        body TEXT,
        isFavorite INTEGER DEFAULT 0
      )
    ''');
    await db.execute('''
      CREATE TABLE Comments (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        postId INTEGER,
        name TEXT,
        email TEXT,
        body TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        email TEXT,
        phone TEXT,
        password TEXT
      )
    ''');
  }

  static Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Create users table if upgrading from version 1
      await db.execute('''
        CREATE TABLE IF NOT EXISTS users (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT,
          email TEXT,
          phone TEXT,
          password TEXT
        );
      ''');
    }
    if (oldVersion < 3) {
      // Ensure users table exists for version 3
      await db.execute('''
        CREATE TABLE IF NOT EXISTS users (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT,
          email TEXT,
          phone TEXT,
          password TEXT
        );
      ''');
    }
  }

  static Future<void> insertPost(PostModel post) async {
    final db = await database;
    await db.insert(
      'Posts',
      post.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<List<PostModel>> getPosts() async {
    final db = await database;
    final List<Map<String, dynamic>> result = await db.query('Posts');
    return result.map((e) => PostModel.fromJson(e)).toList();
  }

  static Future<void> deleteAllPosts() async {
    final db = await database;
    await db.delete('Posts');
  }

  static Future<void> deletePost(int postId) async {
    final db = await database;
    await db.delete('Posts', where: 'id = ?', whereArgs: [postId]);
  }

  static Future<PostModel> getPost(int postId) async {
    final db = await database;
    final List<Map<String, dynamic>> result = await db.query(
      'Posts',
      where: 'id = ?',
      whereArgs: [postId],
    );
    if (result.isEmpty) {
      return PostModel(userId: 0, id: 0, title: '', body: '');
    }
    return PostModel.fromJson(result.first);
  }

  static Future<void> insertComment(PostCommentModel comment) async {
    final db = await database;
    await db.insert('Comments', comment.toJson());
  }

  static Future<List<PostCommentModel>> getComments(int postId) async {
    final db = await database;
    final List<Map<String, dynamic>> result = await db.query(
      'Comments',
      where: 'postId = ?',
      whereArgs: [postId],
    );
    return result.map((e) => PostCommentModel.fromJson(e)).toList();
  }

  static Future<void> insertFavorite(int postId) async {
    final db = await database;
    final sharedPreferences = await SharedPreferences.getInstance();
    final userId = sharedPreferences.getInt('userId');
    if (userId == null) return;
    await db.insert('Favorites', {'postId': postId, 'userId': userId});
  }

  static Future<List<int>> getFavorites() async {
    final db = await database;
    final sharedPreferences = await SharedPreferences.getInstance();
    final userId = sharedPreferences.getInt('userId');
    if (userId == null) return [];
    final List<Map<String, dynamic>> result = await db.query('Favorites', where: 'userId = ?', whereArgs: [userId]);
    return result.map((e) => e['postId'] as int).toList();
  }

  static Future<void> deleteFavorite(int postId) async {
    final db = await database;
    final sharedPreferences = await SharedPreferences.getInstance();
    final userId = sharedPreferences.getInt('userId');
    if (userId == null) return;
    await db.delete(
      "Favorites",
      where: "postId = ? AND userId = ?",
      whereArgs: [postId, userId],
    );
  }

  static Future<void> insertUser(UsersModel user) async {
    final db = await database;
    await db.insert('users', user.toJson());
  }

  static Future<int> getUser(String email, String password) async {
    final db= await database;
    final List<Map<String, dynamic>> result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    if (result.isEmpty) return 0;
    return result.first['id'] as int;
  }

  static Future<UsersModel> getUserModel(String id) async {
    final db = await database;
    final List<Map<String, dynamic>> result = await db.query(
      'users',
      where: 'id = ? ',
      whereArgs: [id],
    );
    if (result.isEmpty) {
      return UsersModel(name: '', email: '', phone: '', password: '');
    }
    return UsersModel.fromJson(result.first);
  }

  static Future<bool> login(String email, String password) async {
    final db = await database;
    final List<Map<String, dynamic>> result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    return result.isNotEmpty;
  }


}
