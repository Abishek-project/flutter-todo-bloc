import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:flutter_todo_bloc/todo_model.dart';
import 'package:meta/meta.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(TodoInitial()) {
    final List<Todo> _todos = [];

    on<AddTodoEvent>((event, emit) {
      _todos.add(event.todo);
      emit(TodoLoaded([..._todos]));
    });

    on<DeleteTodoEvent>((event, emit) {
      _todos.remove(event.todo);
      emit(TodoLoaded([..._todos]));
    });

    on<ToggleTodo>((event, emit) {
      event.todo.isDone = event.isComplete;
      emit(TodoLoaded([..._todos]));
    });
  }
}
