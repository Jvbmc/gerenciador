
class Tarefa {
  int? id;
  String nome;
  bool concluido;

  Tarefa({
    this.id,
    required this.nome,
    required this.concluido,
  });

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'nome': nome,
      'concluido': concluido ? 1 : 0,
    };
  }

  factory Tarefa.fromMap(Map<String, Object?> map) {
    return Tarefa(
      id: map['id'] as int,
      nome: map['nome'] as String,
      concluido: (map['concluido'] as int) == 1,
    );
  }
}
