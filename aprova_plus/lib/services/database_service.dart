import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/question.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  static Database? _database;

  factory DatabaseService() => _instance;

  DatabaseService._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'aprova_plus.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE questions(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        text TEXT,
        options TEXT,
        correctAnswerIndex INTEGER,
        category TEXT,
        subject TEXT,
        difficulty TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE results(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category TEXT,
        subject TEXT,
        score INTEGER,
        totalQuestions INTEGER,
        date TEXT
      )
    ''');
    
    await db.execute('''
      CREATE TABLE saved_materials(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        type TEXT,
        content TEXT,
        url TEXT
      )
    ''');
  }

  Future<void> insertQuestion(Question question) async {
    final db = await database;
    await db.insert('questions', question.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Question>> getQuestions({String? category, String? subject, String? difficulty, int? limit}) async {
    final db = await database;
    String whereClause = '';
    List<dynamic> whereArgs = [];

    if (category != null) {
      whereClause += 'category = ?';
      whereArgs.add(category);
    }

    if (subject != null) {
      if (whereClause.isNotEmpty) whereClause += ' AND ';
      whereClause += 'subject = ?';
      whereArgs.add(subject);
    }

    if (difficulty != null) {
      if (whereClause.isNotEmpty) whereClause += ' AND ';
      whereClause += 'difficulty = ?';
      whereArgs.add(difficulty);
    }

    final List<Map<String, dynamic>> maps = await db.query(
      'questions',
      where: whereClause.isEmpty ? null : whereClause,
      whereArgs: whereArgs.isEmpty ? null : whereArgs,
      limit: limit,
      orderBy: 'RANDOM()',
    );

    return List.generate(maps.length, (i) => Question.fromMap(maps[i]));
  }

  Future<void> insertResult(QuizResult result) async {
    final db = await database;
    await db.insert('results', result.toMap());
  }

  Future<List<QuizResult>> getResults() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('results', orderBy: 'date DESC');
    return List.generate(maps.length, (i) => QuizResult.fromMap(maps[i]));
  }
}
