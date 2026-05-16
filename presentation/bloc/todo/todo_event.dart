import 'package:equatable/equatable.dart';
import '../../../domain/entites/todo_entity.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => [];
}

class AddTodo extends TodoEvent {
  final TodoEntity todo;
  const AddTodo(this.todo);
}

class UpdateTodo extends TodoEvent {
  final TodoEntity todo;
  const UpdateTodo(this.todo);
}

class ToggleTodo extends TodoEvent {
  final int id;
  const ToggleTodo(this.id);
}

class DeleteTodo extends TodoEvent {
  final int id;
  const DeleteTodo(this.id);
}