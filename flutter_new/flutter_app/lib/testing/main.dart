import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter_application_1/api_service.dart';
import 'package:flutter_application_1/post_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PostPage(),
    );
  }
}

class PostPage extends StatefulWidget {
  const PostPage({super.key});

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  final ApiService apiService = ApiService();
  final List<PostModel> posts = [];

  @override
  void initState() {
    super.initState();
    fetchPosts();
  }

Future<void> fetchPosts() async {
  final data = await apiService.getPosts();

  // In dữ liệu JSON ra console (terminal)
  print(const JsonEncoder.withIndent('  ').convert(data));

  setState(() {
    posts.clear();
    posts.addAll(data);
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Danh sách bài viết')),
      body: posts.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(post.title),
                    subtitle: Text(post.body),
                  ),
                );
              },
            ),
    );
  }
}
