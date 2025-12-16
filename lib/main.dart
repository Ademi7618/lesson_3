import 'package:flutter/material.dart';
import 'package:lesson_3/calculatorscreenstate.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
      home: CalculatorScreen()
    );
  }
}

class CalculatorScreen extends StatefulWidget{
  @override
 CalculatorScreenState createState() => CalculatorScreenState();
  
}
