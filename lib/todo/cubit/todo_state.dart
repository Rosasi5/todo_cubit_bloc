
//this file is used to define the state of the application in cubit

import '../../models/todo.dart';

abstract class TodoState {}

class InitTodoState extends TodoState {}

class LoadingTodoState extends TodoState {}

class ErrorTodoState extends TodoState {
  final String message;
  ErrorTodoState(this.message);
}

class ResponseTodoState extends TodoState {
  final List<Todo> todos;
  ResponseTodoState(this.todos);
}

