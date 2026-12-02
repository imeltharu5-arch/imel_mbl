import 'package:bmi_calculator_3/input_page.dart';
import 'package:bmi_calculator_3/result_page.dart';
//import 'package:bmi_calculator_3/result_page.dart';
import 'package:flutter/material.dart';
//import 'input_page.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: const InputPage(),
      routes: {
        '/result_page':(context) => const ResultPage()
      
      },
    );
  }
}