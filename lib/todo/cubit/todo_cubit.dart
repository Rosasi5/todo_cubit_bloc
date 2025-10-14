import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit_bloc/repository_apicalls/todo_repository.dart';
import 'package:todo_cubit_bloc/todo/cubit/todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  final TodoRepository _repository;//this is the repository of the api
  TodoCubit(this._repository) : super(InitTodoState());

  Future<void> fetchTodo() async {//this function is used to fetch the todos from the api
    emit(LoadingTodoState());
    try{
      final todos = await _repository.getAll();
      emit(ResponseTodoState(todos));
    } catch (e) {
      emit(ErrorTodoState(e.toString()));
    }
  }
}