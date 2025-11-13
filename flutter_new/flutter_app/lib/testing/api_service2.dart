import 'package:dio/dio.dart';
import 'post_model2.dart';

class ApiService2 {
  final Dio _dio = Dio();
  Future<List<PostModel2>> getPosts() async {
    try {
      final response = await _dio.get(
        'https://jsonplaceholder.typicode.com/users',
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => PostModel2.fromJson(json)).toList();
      } else {
        throw Exception("lỗi tải dữ liệu");
      }
    } catch (e) {
      print("lỗi khi gọi Api $e");
      return [];
    }
  }

  Future<PostModel2?> fetchPostById(String postId) async {
    // await Future.delayed(const Duration(seconds: 2));
    return null;
  }
}
