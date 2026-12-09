
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import '../models/tarefa.dart';

class BancoDados {
  static Database? _banco;

  static Future<Database> get banco async {
    if (_banco != null) return _banco!;

    if (kIsWeb) {
      _banco = await databaseFactoryFfiWeb.openDatabase(
        'gerenciador.db',
        options: OpenDatabaseOptions(
          version: 1,
          onCreate: (db, version) async {
            await _criarTabela(db);
          },
        ),
      );
    } else {
      sqfliteFfiInit();

      final diretorio = await getApplicationSupportDirectory();
      final caminho = p.join(diretorio.path, 'gerenciador.db');

      _banco = await databaseFactoryFfi.openDatabase(
        caminho,
        options: OpenDatabaseOptions(
          version: 1,
          onCreate: (db, version) async {
            await _criarTabela(db);
          },
        ),
      );
    }

    return _banco!;
  }

  static Future<void> _criarTabela(Database db) async {
    await db.execute('''
      CREATE TABLE tarefas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nome TEXT NOT NULL,
        concluido INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  static Future<List<Tarefa>> listarTarefas() async {
    final db = await banco;
    final resultado = await db.query(
      'tarefas',
      orderBy: 'id DESC',
    );

    return resultado.map((map) => Tarefa.fromMap(map)).toList();
  }

  static Future<int> adicionarTarefa(Tarefa tarefa) async {
    final db = await banco;
    return await db.insert('tarefas', tarefa.toMap());
  }

  static Future<int> atualizarTarefa(Tarefa tarefa) async {
    final db = await banco;
    return await db.update(
      'tarefas',
      tarefa.toMap(),
      where: 'id = ?',
      whereArgs: [tarefa.id],
    );
  }

  static Future<int> excluirTarefa(int id) async {
    final db = await banco;
    return await db.delete(
      'tarefas',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
