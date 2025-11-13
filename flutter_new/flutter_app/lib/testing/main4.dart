import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_router2.dart';
// import 'package:flutter_application_1/main.dart';c
void main (){
  runApp(const MyApp());

}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: app_router2, 
    );
  }
}
