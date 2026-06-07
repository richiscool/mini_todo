import 'package:flutter/material.dart';
import 'package:mini_todo/todo.dart';

class ToDo extends StatefulWidget {
  const ToDo({super.key});

  @override
  State<ToDo> createState() => _ToDoState();
}

class _ToDoState extends State<ToDo> {
  final TextEditingController controller = TextEditingController();

  List<Todo> tasks = [];

  void addTask() {
    if (controller.text.isEmpty) {
      return;
    }

    setState(() {
      var todo = Todo(title: controller.text, completed: false);
      tasks.add(todo);
      controller.clear();
    });
  }

  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  void updateTask(int index, bool isComplete) {
    setState(() {
      tasks[index].completed = isComplete;
    });
  }

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue [300],
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: 'Enter a task',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: addTask,
              style: ButtonStyle(minimumSize: WidgetStatePropertyAll(Size.fromHeight(50))),
              child: const Text('Add Task', )),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: Checkbox(
                        value: tasks[index].completed,
                        onChanged: (bool? value) {
                          updateTask(index, value !);
                        },
                      ),
                      title: Text(tasks[index].title, style: TextStyle(decoration: tasks[index].completed ? TextDecoration.lineThrough : TextDecoration.none)),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {deleteTask(index);},
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
