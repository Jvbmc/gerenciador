import 'package:flutter_test/flutter_test.dart';
import 'package:gerenciador/models/tarefa.dart';

void main() {
  test('tarefa vai para o banco e volta igual', () {
    final tarefa = Tarefa(id: 7, nome: 'Estudar Flutter', concluido: true);
    final mapa = tarefa.toMap();
    expect(mapa['concluido'], 1);

    final volta = Tarefa.fromMap(mapa);
    expect(volta.id, 7);
    expect(volta.nome, 'Estudar Flutter');
    expect(volta.concluido, true);
  });
}
