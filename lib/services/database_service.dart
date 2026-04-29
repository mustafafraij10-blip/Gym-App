import 'package:gym_access/models/exercise_model.dart';
import 'package:gym_access/models/personal_info_model.dart';
import 'package:gym_access/models/user_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  DatabaseService._();
  static final DatabaseService instance = DatabaseService._();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'gym_access.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            full_name TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE,
            password TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE exercises(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            sets TEXT NOT NULL,
            reps_or_duration TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE personal_info(
            user_id INTEGER PRIMARY KEY,
            full_name TEXT NOT NULL,
            birth_date TEXT NOT NULL,
            gender TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<int> createUser(UserModel user) async {
    final db = await database;
    return db.insert('users', user.toMap());
  }

  Future<UserModel?> getUserByEmail(String email) async {
    final db = await database;
    final result = await db.query('users', where: 'email = ?', whereArgs: [email]);
    if (result.isEmpty) return null;
    return UserModel.fromMap(result.first);
  }

  Future<UserModel?> login(String email, String password) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    if (result.isEmpty) return null;
    return UserModel.fromMap(result.first);
  }

  Future<UserModel?> getUserById(int id) async {
    final db = await database;
    final result = await db.query('users', where: 'id = ?', whereArgs: [id]);
    if (result.isEmpty) return null;
    return UserModel.fromMap(result.first);
  }

  Future<List<ExerciseModel>> getExercises() async {
    final db = await database;
    final result = await db.query('exercises', orderBy: 'id DESC');
    return result.map(ExerciseModel.fromMap).toList();
  }

  Future<int> addExercise(ExerciseModel exercise) async {
    final db = await database;
    return db.insert('exercises', exercise.toMap());
  }

  Future<int> updateExercise(ExerciseModel exercise) async {
    final db = await database;
    return db.update(
      'exercises',
      exercise.toMap(),
      where: 'id = ?',
      whereArgs: [exercise.id],
    );
  }

  Future<int> deleteExercise(int id) async {
    final db = await database;
    return db.delete('exercises', where: 'id = ?', whereArgs: [id]);
  }

  Future<PersonalInfoModel?> getPersonalInfo(int userId) async {
    final db = await database;
    final result = await db.query(
      'personal_info',
      where: 'user_id = ?',
      whereArgs: [userId],
    );
    if (result.isEmpty) return null;
    return PersonalInfoModel.fromMap(result.first);
  }

  Future<void> upsertPersonalInfo(PersonalInfoModel info) async {
    final db = await database;
    await db.insert(
      'personal_info',
      info.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}
