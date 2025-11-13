import 'package:dio/dio.dart';
import 'package:flutter_application_1/post_model.dart';

class ApiService {
  final Dio _dio = Dio();

  Future<List<PostModel>> getPosts() async {
    try {
      final response = await _dio.get('https://jsonplaceholder.typicode.com/posts');
      if (response.statusCode == 200) {
        final List<dynamic> data=  response.data; // đây là list JSON

         return data.map((json) => PostModel.fromJson(json)).toList();

      } else {
        throw Exception('Lỗi tải dữ liệu');
      }
    } catch (e) {
      print('Lỗi khi gọi API: $e');
      return [];
    }
  }
}


// List => Map <= tim hieu Map
// API Restful
// Json => object, array
// viet cac vi du khac voi cac api khac nhau
// Go Router => https://pub.dev/packages/go_router