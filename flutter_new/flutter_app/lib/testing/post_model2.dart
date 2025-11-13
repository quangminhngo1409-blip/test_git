// import 'package:flutter/foundation.dart';

// unique
class PostModel2 {
  final int id;
  final String name;
  final String email;
  final String city;

  PostModel2({
    required this.id,
    required this.name,
    required this.email,
    required this.city,
  });
  factory PostModel2.fromJson(Map<String, dynamic> json) {
    return PostModel2(
      id: json['id']?? 0,
      name: json['name']??"",
      email: json['email']??"",
      city: json['city']??"",
    );
  }
  Map <String,dynamic> toJson(){
    return {
      'id':id ,
      'name': name,
      'email':email,
      'city':city,

    };
  }
}
