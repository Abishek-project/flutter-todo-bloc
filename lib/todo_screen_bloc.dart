import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todo_bloc/Bloc/bloc/todo_bloc.dart';

import 'package:flutter_todo_bloc/todo_model.dart';

class TodoScreenBloc extends StatefulWidget {
  const TodoScreenBloc({super.key});

  @override
  State<TodoScreenBloc> createState() => _TodoScreenCubitState();
}

class _TodoScreenCubitState extends State<TodoScreenBloc> {
  List<Todo> todoList = [];

  final TextEditingController taskController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  void dispose() {
    taskController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void showAcceptDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Create New Task'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: taskController,
                decoration: const InputDecoration(
                  labelText: 'Task name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              child: const Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            ElevatedButton(
              child: const Text('Create'),
              onPressed: () {
                final task = taskController.text.trim();
                final descriptionText = descriptionController.text.trim();
                if (task.isEmpty || descriptionText.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Both fields are required')),
                  );
                  return;
                }
                context.read<TodoBloc>().add(
                  AddTodoEvent(
                    todo: Todo(title: task, description: descriptionText),
                  ),
                );
                taskController.clear();
                descriptionController.clear();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("My Todo"),
        backgroundColor: Colors.purple.shade400,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showAcceptDialog(context),
        backgroundColor: Colors.purple.shade400,
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) {
          if (state is TodoInitial) {
            return Center(
              child: Text(
                'No tasks yet.\nTap + to add a new task.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            );
          } else if (state is TodoLoaded) {
            return ListView.builder(
              itemCount: state.todoList.length,
              itemBuilder: (context, index) {
                final todoData = state.todoList[index];
                return Dismissible(
                  key: UniqueKey(),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    context.read<TodoBloc>().add(
                      DeleteTodoEvent(todo: todoData),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Task deleted')),
                    );
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(
                      vertical: 6,
                      horizontal: 12,
                    ),
                    child: ListTile(
                      onTap: () {},
                      title: Text(
                        todoData.title,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          decoration: todoData.isDone
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      subtitle: Text(
                        todoData.description,
                        style: TextStyle(
                          decoration: todoData.isDone
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      trailing: Checkbox(
                        value: todoData.isDone,
                        checkColor: Colors.white,
                        activeColor: Colors.green,
                        onChanged: (value) {
                          context.read<TodoBloc>().add(
                            ToggleTodo(todoData, isComplete: value ?? false),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            );
          }
          return SizedBox.shrink();
        },
      ),
    );
  }
}
