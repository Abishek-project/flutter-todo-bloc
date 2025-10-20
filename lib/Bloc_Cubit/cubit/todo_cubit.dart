import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_todo_bloc/todo_model.dart';
part 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(TodoInitial());

  final List<Todo> _todos = [];

  void addTodo(Todo todo) {
    _todos.add(todo);
    emit(TodoAdded(todoList: [..._todos]));
  }

  void removeTodo(Todo todo) {
    _todos.remove(todo);
    emit(TodoAdded(todoList: [..._todos]));
  }

  void toggleTodo(Todo todo, bool value) {
    todo.isDone = value;
    emit(TodoAdded(todoList: [..._todos]));
  }
}
