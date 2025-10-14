import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit_bloc/repository_apicalls/todo_repository.dart';
import 'package:todo_cubit_bloc/todo/cubit/todo_cubit.dart';
import 'package:todo_cubit_bloc/todo/views/todo_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context){
    return BlocProvider(
        create: (context) => TodoCubit(TodoRepository()),
        child: const MaterialApp(
          home: TodoPage(),
        ),
    );
  }
}

