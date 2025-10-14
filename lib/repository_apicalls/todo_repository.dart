


// ******* This file separates API logic from the UI logic

//This file is used to create the repository of the api

import 'dart:convert';//this is used to convert the json to dart

import 'package:http/http.dart' as http;//this is used to make the api call
import 'package:todo_cubit_bloc/models/todo.dart';//this is used to create the model of the api

class TodoRepository {
  Future<List<Todo>> getAll() async {//this function is used to get all the todos from the api
    //const url = 'https://jsonplaceholder.typicode.com/todos';//this is the url of the api
    //final uri = Uri.parse(url);//this is the uri of the api
    //final response = await http.get(uri);//this is the response of the api
    final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/todos'));

    if(response.statusCode == 200){
      final json = jsonDecode(response.body) as List;//this is the json of the api

      final result = json.map((e) {//this is the map of the api to convert the json to dart
        return Todo(//this is the model of the api
          id: e['id'],
          userId: e['userId'],
          title: e['title'],
          completed: e['completed'],
        );
      }).toList();//this is the list of the api
      return result;//this is the list of the api
    } else {
      throw Exception( 'Failed to load todos with status code ${response.statusCode}');
    }
  }
}