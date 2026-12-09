
import 'package:flutter/material.dart';
import 'package:gerenciador/database/banco_dados.dart';
import 'package:gerenciador/models/tarefa.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TelaInicial(),
    );
  }
}

class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  final List<Tarefa> tarefas = [];
  final TextEditingController _tarefas = TextEditingController();

  bool carregando = true;
  String? erro;

  @override
  void initState() {
    super.initState();
    carregarTarefas();
  }

  Future<void> carregarTarefas() async {
    try {
      final resultado = await BancoDados.listarTarefas();

      if (!mounted) return;

      setState(() {
        tarefas
          ..clear()
          ..addAll(resultado);
        carregando = false;
        erro = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        carregando = false;
        erro = 'Não foi possível carregar as tarefas: $e';
      });
    }
  }

  Future<void> adicionarTarefa() async {
    final nome = _tarefas.text.trim();

    if (nome.isEmpty) return;

    final tarefa = Tarefa(
      nome: nome,
      concluido: false,
    );

    try {
      final id = await BancoDados.adicionarTarefa(tarefa);
      tarefa.id = id;

      if (!mounted) return;

      setState(() {
        tarefas.insert(0, tarefa);
      });

      _tarefas.clear();
      Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao salvar tarefa: $e')),
      );
    }
  }

  Future<void> alterarConclusao(int index, bool concluido) async {
    final tarefa = tarefas[index];
    final estadoAnterior = tarefa.concluido;

    setState(() {
      tarefa.concluido = concluido;
    });

    try {
      await BancoDados.atualizarTarefa(tarefa);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        tarefa.concluido = estadoAnterior;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao atualizar tarefa: $e')),
      );
    }
  }

  Future<void> excluirTarefa(int index) async {
    final tarefa = tarefas[index];

    if (tarefa.id == null) return;

    try {
      await BancoDados.excluirTarefa(tarefa.id!);

      if (!mounted) return;

      setState(() {
        tarefas.removeAt(index);
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao excluir tarefa: $e')),
      );
    }
  }

  void abrirDialogo() {
    _tarefas.clear();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Nova Tarefa'),
          content: TextField(
            controller: _tarefas,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'Digite sua tarefa',
            ),
            onSubmitted: (_) => adicionarTarefa(),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: adicionarTarefa,
              child: const Text('Salvar'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _tarefas.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        title: const Text('Minhas Tarefas'),
      ),
      body: carregando
          ? const Center(child: CircularProgressIndicator())
          : erro != null
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(erro!, textAlign: TextAlign.center),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            carregando = true;
                          });
                          carregarTarefas();
                        },
                        child: const Text('Tentar novamente'),
                      ),
                    ],
                  ),
                )
              : Column(
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      'Bem-vindo!',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: abrirDialogo,
                      icon: const Icon(Icons.add),
                      label: const Text('Adicionar Tarefa'),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: tarefas.isEmpty
                          ? const Center(
                              child: Text('Nenhuma tarefa cadastrada.'),
                            )
                          : ListView.builder(
                              itemCount: tarefas.length,
                              itemBuilder: (context, index) {
                                final tarefa = tarefas[index];

                                return Column(
                                  children: [
                                    ListTile(
                                      leading: Checkbox(
                                        value: tarefa.concluido,
                                        onChanged: (novoValor) {
                                          alterarConclusao(
                                            index,
                                            novoValor ?? false,
                                          );
                                        },
                                      ),
                                      title: Text(
                                        tarefa.nome,
                                        style: TextStyle(
                                          decoration: tarefa.concluido
                                              ? TextDecoration.lineThrough
                                              : TextDecoration.none,
                                        ),
                                      ),
                                      trailing: IconButton(
                                        onPressed: () {
                                          excluirTarefa(index);
                                        },
                                        icon: const Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                        ),
                                      ),
                                    ),
                                    const Divider(),
                                  ],
                                );
                              },
                            ),
                    ),
                  ],
                ),
    );
  }
}
