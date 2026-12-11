# Gerenciador de Tarefas

App em Flutter para organizar tarefas do dia: adicionar, marcar como concluída e excluir. As tarefas ficam salvas no próprio aparelho com SQLite, então continuam lá depois de fechar o app.

**[Abrir no navegador](https://jvbmc.github.io/gerenciador/)** · **[Baixar para Android](https://github.com/Jvbmc/gerenciador/releases/latest)**

<img src="docs/tela.png" width="280" alt="Lista com três tarefas, cada uma com caixa de seleção e botão de excluir">

## Como usar

1. Toque em **Adicionar Tarefa**, escreva e salve.
2. Marque a caixa para concluir; a tarefa fica riscada.
3. Toque na lixeira para excluir.

## Tecnologias

- **Flutter e Dart**
- **SQLite** (`sqflite_common_ffi`), também na versão web
- **GitHub Actions**: roda os testes e publica a versão web a cada mudança

Se salvar no banco falhar, o app desfaz a mudança na tela e avisa, para a lista nunca mostrar algo que não foi salvo.

## Rodar

Precisa do [Flutter](https://docs.flutter.dev/get-started/install) instalado.

```bash
flutter pub get
flutter run -d chrome
flutter test
```

## Estrutura

```text
lib/
  main.dart                 telas e ações
  models/tarefa.dart        a tarefa e a conversão para o banco
  database/banco_dados.dart criar, listar, atualizar e excluir
```

## Autor

João Bento · [jvbmc.github.io](https://jvbmc.github.io/)
