import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("All Recipes")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Navigate using route name
            Navigator.pushNamed(context, '/detail');
          },
          child: const Text("Go to Second Screen"),
        ),
      ),
    );
  }
}
