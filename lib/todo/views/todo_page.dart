
//This file is used to create the UI of the page


import 'package:flutter/material.dart';//this is used to create the UI of the page
import 'package:flutter_bloc/flutter_bloc.dart';//this is used to create the cubit of the page
import 'package:todo_cubit_bloc/todo/cubit/todo_cubit.dart';//this is used to create the cubit of the page
import 'package:todo_cubit_bloc/todo/cubit/todo_state.dart';//this is used to create the cubit of the page

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {

  @override
  void initState(){//this function is called when the page is loaded so that the data can be fetched
    super.initState();//this function calls the super class initState() to ensure that the state is initialized correctly in the parent class.
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {//this method is used to schedule a callback function after the first frame is rendered and drawn completely on the screen so that the callback function can be executed. | the timestamp is the time that the callback function is called
      final cubit = context.read<TodoCubit>();//this is the cubit of the page
      cubit.fetchTodo();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cubit API calls')),

      body: BlocBuilder<TodoCubit, TodoState>(
          builder: (context, state) {
            if (state is InitTodoState || state is LoadingTodoState) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ResponseTodoState) {
              final todos = state.todos;
              return ListView.builder(
                itemCount: todos.length,
                itemBuilder: (context, index) {
                  final todo = todos[index];
                  return ListTile(
                      title: Text(todo.title)
                  );
                },
              );
            } else if (state is ErrorTodoState) {
              return Center(child: Text(state.message));
            }
            return Center(child: Text(state.toString()));
          }
      ),
    );
  }
}