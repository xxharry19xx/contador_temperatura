import 'package:flutter/material.dart';
//import 'package:hello_world_app/presentation/screens/counter/counter_functions_screen.dart';
import 'package:hello_world_app/presentation/screens/counter/counter_temperatura_screen.dart';
//import 'package:hello_world_app/presentation/screens/counter/counter_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // AQUÍ VA EL THEMEDATA
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue, // <-- ESTO es lo que activa el color celeste del video
        //primarySwatch: Colors.blue, // <-- Define que el color principal sea azul/celeste
      ),
      
      //home: const CounterScreen(),
      home: const CounterTemperaturaScreen()
    );
  }
}
