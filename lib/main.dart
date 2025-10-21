import 'package:flutter/material.dart';

void main() => runApp(const SetStateTodoApp());

class SetStateTodoApp extends StatelessWidget {
  const SetStateTodoApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'setState ToDo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const TodoHomePage(),
    );
  }
}

class TodoItem {
  String title;
  bool done;
  TodoItem(this.title, {this.done = false});
}

class TodoHomePage extends StatefulWidget {
  const TodoHomePage({super.key});
  @override
  State<TodoHomePage> createState() => _TodoHomePageState();
}

class _TodoHomePageState extends State<TodoHomePage> {
  final List<TodoItem> _items = [];
  final TextEditingController _ctrl = TextEditingController();

  void _addItem(String title) {
    if (title.trim().isEmpty) return;
    setState(() => _items.insert(0, TodoItem(title.trim())));
    _ctrl.clear();
    Navigator.of(context).pop();
  }

  void _toggleDone(int index) => setState(() => _items[index].done = !_items[index].done);

  void _removeItem(int index) => setState(() => _items.removeAt(index));

  Future<void> _showAddDialog() async {
    _ctrl.clear();
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Adicionar tarefa'),
        content: TextField(
          controller: _ctrl,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Título da tarefa'),
          onSubmitted: _addItem,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancelar')),
          ElevatedButton(onPressed: () => _addItem(_ctrl.text), child: const Text('Adicionar')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ToDo — setState (Exemplo)')),
      body: _items.isEmpty
          ? const Center(child: Text('Nenhuma tarefa. Toque em + para adicionar.'))
          : ListView.builder(
              itemCount: _items.length,
              itemBuilder: (context, i) {
                final item = _items[i];
                return Dismissible(
                  key: ValueKey(item.hashCode),
                  direction: DismissDirection.endToStart,
                  onDismissed: (_) => _removeItem(i),
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  child: ListTile(
                    title: Text(item.title, style: TextStyle(decoration: item.done ? TextDecoration.lineThrough : null)),
                    leading: Checkbox(value: item.done, onChanged: (_) => _toggleDone(i)),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}