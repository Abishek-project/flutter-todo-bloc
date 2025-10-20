part of 'todo_cubit.dart';

@immutable
sealed class TodoState {}

final class TodoInitial extends TodoState {}

final class TodoAdded extends TodoState {
  final List<Todo> todoList;

  TodoAdded({required this.todoList});
}
