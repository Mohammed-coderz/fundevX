import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../model/post_model.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  List<PostModel> posts = [];
  bool isLoading = true;
  final url = Uri.parse("https://jsonplaceholder.typicode.com/posts");

  Future getPosts() async {
    setState(() {
      isLoading = true;
    });
    final response = await http.get(url);
    print(response.statusCode);
    print(response.body);
    final data = jsonDecode(response.body);
    print(data);
    posts = (data as List).map((e) => PostModel.fromJson(e)).toList();
    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    getPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Posts Screen"), centerTitle: true),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.separated(
              itemBuilder: (context, index) {
                final post = posts[index];
                if (posts.isEmpty) {
                  return Center(child: Text("there is no data"));
                }
                return ListTile(
                  title: Text(
                    post.title ?? "-",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    post.body ?? "-",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300),
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return Divider();
              },
              itemCount: posts.length,
            ),
    );
  }
}
