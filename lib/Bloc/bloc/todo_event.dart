part of 'todo_bloc.dart';

@immutable
sealed class TodoEvent {}

final class AddTodoEvent extends TodoEvent {
  final Todo todo;
  AddTodoEvent({required this.todo});
}

final class DeleteTodoEvent extends TodoEvent {
  final Todo todo;
  DeleteTodoEvent({required this.todo});
}

final class ToggleTodo extends TodoEvent {
  final bool isComplete;
  final Todo todo;
  ToggleTodo(this.todo, {required this.isComplete});
}
