import 'package:flutter/material.dart';

void main() {
  runApp(const SimpleTodo());
}

class SimpleTodo extends StatelessWidget {
  const SimpleTodo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple ToDo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class Task {
  final String title;
  bool isDone;

  Task({required this.title, this.isDone = false});
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> _tasks = [];
  final TextEditingController _controller = TextEditingController();
  void _showPopUp() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Add Task',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          content: TextField(
            controller: _controller,
            decoration: InputDecoration(hintText: 'Add your task here..'),
          ),
          actions: [
            TextButton(onPressed: _addTask, child: const Text('Add Task')),
          ],
        );
      },
    );
  }

  void _addTask() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      _tasks.add(Task(title: _controller.text.trim()));
      _controller.clear();
    });
    Navigator.pop(context);
  }

  // final _tasks = List.generate(5, (index) => false);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple ToDo'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Checkbox(
              value: _tasks[index].isDone,
              onChanged: (value) {
                setState(() {
                  _tasks[index].isDone = !_tasks[index].isDone;
                });
              },
            ),
            title: Text(
              _tasks[index].title,
              style: TextStyle(
                decoration: _tasks[index].isDone
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
                color: _tasks[index].isDone ? Colors.grey : Colors.black,
              ),
            ),
            trailing: IconButton(
              onPressed: () {
                setState(() {
                  _tasks.removeAt(index);
                });
              },
              icon: const Icon(Icons.delete),
            ),
            onTap: () {
              setState(() {
                _tasks[index].isDone = !_tasks[index].isDone;
              });
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showPopUp,
        shape: CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
