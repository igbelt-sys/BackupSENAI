import 'package:exemplo_sqflite/nota_model.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class NotaDbhelper {
  static const String dbNome = 'notas.db';
  static const String tableNome = 'notas';
  static const String createTable = '''
    CREATE TABLE IF NOT EXISTS $tableNome(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      titulo TEXT NOT NULL,
      conteudo TEXT NOT NULL
    )
  ''';

  Future<Database> _getDB() async {
    return openDatabase(
      join(await getDatabasesPath(), dbNome),
      onCreate: (db, version) => db.execute(createTable),
      version: 1,
    );
  }

  Future<int> create(Nota nota) async {
    try {
      final Database db = await _getDB();
      return db.insert(tableNome, nota.toMap());
    } catch (e) {
      debugPrint('Erro ao criar nota: $e');
      rethrow;
    }
  }

  Future<List<Nota>> getNotas() async {
    try {
      final Database db = await _getDB();
      final List<Map<String, dynamic>> maps = await db.query(
        tableNome,
        orderBy: 'id DESC',
      );
      return List.generate(maps.length, (index) => Nota.fromMap(maps[index]));
    } catch (e) {
      debugPrint('Erro ao buscar notas: $e');
      return [];
    }
  }

  Future<int> updateNota(Nota nota) async {
    try {
      final Database db = await _getDB();
      return db.update(
        tableNome,
        nota.toMap(),
        where: 'id = ?',
        whereArgs: [nota.id],
      );
    } catch (e) {
      debugPrint('Erro ao atualizar nota: $e');
      rethrow;
    }
  }

  Future<int> deleteNota(int id) async {
    try {
      final Database db = await _getDB();
      return db.delete(
        tableNome,
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      debugPrint('Erro ao excluir nota: $e');
      rethrow;
    }
  }
}
