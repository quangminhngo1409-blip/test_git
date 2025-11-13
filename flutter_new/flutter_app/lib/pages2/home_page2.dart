import 'package:flutter/material.dart';
// import 'dart:convert';
import 'package:flutter_application_1/api_service2.dart';
import 'package:flutter_application_1/post_model2.dart';
import 'package:go_router/go_router.dart';
void main() {
  runApp(const HomePage2());
}

class HomePage2 extends StatelessWidget {
  const HomePage2({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: UserListPage(),
    );
  }
}

class UserListPage extends StatefulWidget {
  const UserListPage({super.key});

  @override
  State<UserListPage> createState() => _UserListPageState();
}

class _UserListPageState extends State<UserListPage> {
  final ApiService2 apiService = ApiService2();
  List<PostModel2> users = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    final data = await apiService.getPosts();
    setState(() {
      users = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Danh sách người dùng')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                // GestureDetector(
                //   onLo
                // )
                return InkWell(
                  onTap: () {
                    context.push("/about");
                  },
                  child: Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(user.name),
                    subtitle: Text('${user.email}\n${user.city}'),
                    leading: CircleAvatar(child: Text(user.id.toString())),
                  ),
                ),
                );
              },
            ),
    );
  }
}