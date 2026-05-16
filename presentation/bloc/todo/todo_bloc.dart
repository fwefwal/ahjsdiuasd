import 'package:flutter_bloc/flutter_bloc.dart';
import 'todo_event.dart';
import 'todo_state.dart';
import '../../../domain/entites/todo_entity.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(const TodoState()) {
    on<AddTodo>(_onAddTodo);
    on<UpdateTodo>(_onUpdateTodo);
    on<ToggleTodo>(_onToggleTodo);
    on<DeleteTodo>(_onDeleteTodo);
  }

  void _onAddTodo(AddTodo event, Emitter<TodoState> emit) {
    final newTodos = List<TodoEntity>.from(state.todos)
      ..add(event.todo);
    emit(state.copyWith(todos: newTodos));
  }

  void _onUpdateTodo(UpdateTodo event, Emitter<TodoState> emit) {
    final newTodos = state.todos.map((todo) {
      return todo.id == event.todo.id ? event.todo : todo;
    }).toList();
    emit(state.copyWith(todos: newTodos));
  }

  void _onToggleTodo(ToggleTodo event, Emitter<TodoState> emit) {
    final newTodos = state.todos.map((todo) {
      if (todo.id == event.id) {
        return todo.copyWith(isCompleted: !todo.isCompleted);
      }
      return todo;
    }).toList();
    emit(state.copyWith(todos: newTodos));
  }

  void _onDeleteTodo(DeleteTodo event, Emitter<TodoState> emit) {
    final newTodos = state.todos.where((todo) => todo.id != event.id).toList();
    emit(state.copyWith(todos: newTodos));
  }
}