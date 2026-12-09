import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatefulWidget {
  const MeuApp({super.key});

  @override
  State<MeuApp> createState() => _MeuAppState();
}

class _MeuAppState extends State<MeuApp> {
  final List<String> tarefas = [];
  final TextEditingController _tarefas = TextEditingController();

  @override
  void dispose(){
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
                          title: Text('Nova Tarefa'),
                          content: TextField(controller: _tarefas,),
                          actions: [
                            ElevatedButton(onPressed: (){}, child: Text('Salvar')),
                            ElevatedButton(onPressed: (){}, child: Text('Cancelar'))
                          ],);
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
                            leading: Checkbox(value: false, onChanged: null),
                            title: Text(tarefas[index]),
                          ),
                          Divider(),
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
