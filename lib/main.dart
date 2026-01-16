import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:instagram/pages/home.dart';

void main() {
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return const Center(
      child: SizedBox(
        height: 100,
        width: 100,
        child: CupertinoActivityIndicator(),
      ),
    );
  };

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}
