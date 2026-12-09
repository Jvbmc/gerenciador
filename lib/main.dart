import 'dart:isolate';

import 'package:flutter/material.dart';
import 'package:gerenciador/models/tarefa.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatefulWidget {
  const MeuApp({super.key});

  @override
  State<MeuApp> createState() => _MeuAppState();
}

class _MeuAppState extends State<MeuApp> {
  final List<Tarefa> tarefas = [];
  final TextEditingController _tarefas = TextEditingController();

  @override
  void dispose() {
    _tarefas.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.yellow,
          title: const Text('Minhas Tarefas'),
        ),
        body: Builder(
          builder: (context) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Bem Vindo"),
                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text('Nova Tarefa'),
                          content: TextField(controller: _tarefas),
                          actions: [
                            ElevatedButton(
                              onPressed: () {
                                if (_tarefas.text.trim().isEmpty) {
                                  return;
                                }

                                setState(() {
                                  tarefas.add(
                                    Tarefa(
                                      nome: _tarefas.text.trim(),
                                      concluido: false,
                                    ),
                                  );
                                });

                                _tarefas.clear();
                                Navigator.of(context).pop();
                              },
                              child: const Text('Salvar'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text('Cancelar'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: const Text('Adicionar Tarefa'),
                ),

                const SizedBox(height: 20),

                Expanded(
                  child: ListView.builder(
                    itemCount: tarefas.length,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          ListTile(
                            leading: Checkbox(
                              value: tarefas[index].concluido,
                              onChanged: (novoValor) {
                                setState(() {
                                  tarefas[index].concluido = novoValor ?? false;
                                });
                              },
                            ),
                            title: Text(tarefas[index].nome),
                            trailing: IconButton(
                              onPressed: () {
                                setState(() {
                                  tarefas.removeAt(index);
                                });
                              },
                              icon: const Icon(Icons.delete),
                            ),
                          ),

                          const Divider(),
                        ],
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
