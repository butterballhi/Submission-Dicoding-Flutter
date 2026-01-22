import 'package:flutter/material.dart';
import 'package:taekwondo_submission/form_evaluasi.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Evaluasi Fisik Taekwondo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const EvaluasiFisik(),
    );
  }
}
