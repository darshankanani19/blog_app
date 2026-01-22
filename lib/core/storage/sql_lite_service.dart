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
  static Future<Database?> get database async {
    if (_database != null) return _database;
    _database = await _initDatabase();
    return _database;
  }

  static Future<Database> _initDatabase() async {
    // For Windows/Desktop, path handling is more strict
    final databasesPath = await getDatabasesPath();
    final String path = join(databasesPath, 'blog_app.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
      onOpen: (db) => print("Database Opened at: $path"),
    );
  }

  static Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE Favorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER,
        postId INTEGER
      );
      CREATE TABLE Posts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER,
        title TEXT,
        body TEXT ,
        isFavorite INTEGER DEFAULT 0
      );
      CREATE TABLE Comments (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        postId INTEGER,
        name TEXT,
        email TEXT,
        body TEXT
      );
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        email TEXT,
        phone TEXT,
        password TEXT
      )
    ''');
  }

  static Future<void> insertPost(PostModel post) async {
    final db = await database;
    await db?.insert(
      'Posts',
      post.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<List<PostModel>> getPosts() async {
    final db = await database;
    final List<Map<String, dynamic>>? result = await db?.query('Posts');
    if (result == null) return [];
    return result.map((e) => PostModel.fromJson(e)).toList();
  }

  static Future<void> deleteAllPosts() async {
    final db = await database;
    await db?.delete('Posts');
  }

  static Future<void> deletePost(int postId) async {
    final db = await database;
    await db?.delete('Posts', where: 'id = ?', whereArgs: [postId]);
  }

  static Future<PostModel> getPost(int postId) async {
    final db = await database;
    final List<Map<String, dynamic>>? result = await db?.query(
      'Posts',
      where: 'id = ?',
      whereArgs: [postId],
    );
    if (result == null || result.isEmpty) {
      return PostModel(UserId: 0, id: 0, title: '', body: '');
    }
    return PostModel.fromJson(result.first);
  }

  static Future<void> insertComment(PostCommentModel comment) async {
    final db = await database;
    await db?.insert('Comments', comment.toJson());
  }

  static Future<List<PostCommentModel>> getComments(int postId) async {
    final db = await database;
    final List<Map<String, dynamic>>? result = await db?.query(
      'Comments',
      where: 'postId = ?',
      whereArgs: [postId],
    );
    if (result == null) return [];
    return result.map((e) => PostCommentModel.fromJson(e)).toList();
  }

  static Future<void> insertFavorite(int postId) async {
    final db = await database;
    final sharedPreferences = await SharedPreferences.getInstance();
    final userId = sharedPreferences.getInt('userId');
    if (userId == null) return;
    await db?.insert('Favorites', {'postId': postId, 'userId': userId});
  }

  static Future<List<int>> getFavorites() async {
    final db = await database;
    final sharedPreferences = await SharedPreferences.getInstance();
    final userId = sharedPreferences.getInt('userId');
    if (userId == null) return [];
    final List<int>? indexes = await db
        ?.query('Favorites', where: 'userId = ?', whereArgs: [userId])
        .then((value) => value.map((e) => e['postId'] as int).toList());
    if (indexes == null) return [];

    return indexes;
  }

  static Future<void> deleteFavorite(int postId) async {
    final db = await database;
    final sharedPreferences = await SharedPreferences.getInstance();
    final userId = sharedPreferences.getInt('userId');
    if (userId == null) return;
    await db?.delete(
      "Favorites",
      where: "postId = ? AND userId = ?",
      whereArgs: [postId, userId],
    );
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

  static Future<UsersModel> getUserModel(String id) async {
    final db = await database;
    final List<Map<String, dynamic>>? result = await db?.query(
      'users',
      where: 'id = ? ',
      whereArgs: [id],
    );
    if (result == null || result.isEmpty) {
      return UsersModel(name: '', email: '', phone: '', password: '');
    }
    return UsersModel.fromJson(result.first);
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
