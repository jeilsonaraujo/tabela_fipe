import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              Spacer(),
              Center(child: Text('Tabela Fipe de carros', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
              SizedBox(height: 24),
              LinearProgressIndicator(),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
