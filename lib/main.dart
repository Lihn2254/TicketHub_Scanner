import 'package:flutter/material.dart';
import 'package:tickethub_scanner/main_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TicketHub Scanner',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          primary: Colors.blue[700],
          onPrimary: Colors.amber
        )
      ),
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
    );
  }
}
