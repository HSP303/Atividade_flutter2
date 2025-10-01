import 'package:flutter/material.dart';

void main() {
  runApp(const TodoList());
}

class TodoList extends StatefulWidget {
  const TodoList({super.key});

  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  static const _appTitle = 'Todo List Dark';
  final todos = <String>[];
  final controller = TextEditingController();
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();

  void _addTodo() {
    final text = controller.text;
    if (text.isEmpty) return;

    setState(() {
      todos.add(text);
      _listKey.currentState?.insertItem(todos.length - 1,
          duration: const Duration(milliseconds: 400));
      controller.clear();
    });
  }

  void _removeTodo(int index) {
    final removedItem = todos[index];
    setState(() {
      todos.removeAt(index);
      _listKey.currentState?.removeItem(
        index,
        (context, animation) => _buildItem(removedItem, animation, index),
        duration: const Duration(milliseconds: 400),
      );
    });
  }

  Widget _buildItem(String todo, Animation<double> animation, int index) {
    return SizeTransition(
      sizeFactor: animation,
      axisAlignment: 0.0,
      child: Dismissible(
        key: Key('$todo$index'),
        onDismissed: (direction) => _removeTodo(index),
        background: Container(color: Colors.red),
        child: Card(
          color: Colors.grey[850],
          margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          child: ListTile(
            title: Text(todo, style: const TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: _appTitle,
      themeMode: ThemeMode.dark, // força o dark mode
      darkTheme: ThemeData.dark().copyWith(
        primaryColor: Colors.teal,
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.tealAccent,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text(_appTitle)),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: controller,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Digite uma tarefa",
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  filled: true,
                  fillColor: Colors.grey[900],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            Expanded(
              child: AnimatedList(
                key: _listKey,
                initialItemCount: todos.length,
                itemBuilder: (context, index, animation) {
                  return _buildItem(todos[index], animation, index);
                },
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _addTodo,
          child: const Icon(Icons.add, color: Colors.black),
        ),
      ),
    );
  }
}
