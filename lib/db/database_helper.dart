import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/alumno.dart';
import '../models/profesor.dart';

class DatabaseHelper {
  DatabaseHelper._internal();
  static final DatabaseHelper instance = DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'crud_sistema.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE alumnos (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nombre TEXT NOT NULL,
            apellido TEXT NOT NULL,
            edad INTEGER NOT NULL,
            grado TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE profesores (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nombre TEXT NOT NULL,
            apellido TEXT NOT NULL,
            especialidad TEXT NOT NULL,
            telefono TEXT NOT NULL
          )
        ''');
      },
    );
  }



  Future<int> insertAlumno(Alumno alumno) async {
    final db = await database;
    return db.insert('alumnos', alumno.toMap()..remove('id'));
  }

  Future<List<Alumno>> getAlumnos() async {
    final db = await database;
    final result = await db.query('alumnos', orderBy: 'apellido, nombre');
    return result.map((e) => Alumno.fromMap(e)).toList();
  }

  Future<int> updateAlumno(Alumno alumno) async {
    final db = await database;
    return db.update(
      'alumnos',
      alumno.toMap(),
      where: 'id = ?',
      whereArgs: [alumno.id],
    );
  }

  Future<int> deleteAlumno(int id) async {
    final db = await database;
    return db.delete('alumnos', where: 'id = ?', whereArgs: [id]);
  }



  Future<int> insertProfesor(Profesor profesor) async {
    final db = await database;
    return db.insert('profesores', profesor.toMap()..remove('id'));
  }

  Future<List<Profesor>> getProfesores() async {
    final db = await database;
    final result = await db.query('profesores', orderBy: 'apellido, nombre');
    return result.map((e) => Profesor.fromMap(e)).toList();
  }

  Future<int> updateProfesor(Profesor profesor) async {
    final db = await database;
    return db.update(
      'profesores',
      profesor.toMap(),
      where: 'id = ?',
      whereArgs: [profesor.id],
    );
  }

  Future<int> deleteProfesor(int id) async {
    final db = await database;
    return db.delete('profesores', where: 'id = ?', whereArgs: [id]);
  }
}
