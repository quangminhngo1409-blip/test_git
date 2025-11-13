import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trang giới thiệu')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.go('/detail/10'),
          child: const Text('Đi đến chi tiết bài viết 10'),
        ),
      ),
    );
  }
}
