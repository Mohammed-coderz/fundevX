import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../../core/constant/api_const.dart';
import '../model/todo_model.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  List<TodoModel> todo = [];
  bool isLoading = true;
  final url = Uri.parse('https://jsonplaceholder.typicode.com/todos/20');

  Future getTodo() async {
    setState(() {
      isLoading = true;
    });

    final response = await http.get(url);

    final data = jsonDecode(response.body);
    print(data);
    todo = (data as List).map((e) => TodoModel.fromJson(e)).toList();

    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    getTodo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todo Screen"), centerTitle: true),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.separated(
              itemCount: todo.length,

              itemBuilder: (context, index) {
                final todos = todo[index];
                if (todo.isEmpty) {
                  return Center(child: Text("there is no data"));
                }
                return ListTile(
                  leading: Icon(
                    todos.completed == true
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                    color: todos.completed == true
                        ? Colors.green
                        : Colors.red,
                  ),
                  title: Text(todos.title ?? "-"),
                );
              },
              separatorBuilder: (context, index) {
                return Divider();
              },
            ),
    );
  }
}
