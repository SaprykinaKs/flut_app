import 'package:flutter/material.dart';
import 'package:my_app/cats.dart';
import 'package:my_app/style_body_text.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CAT',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        backgroundColor: Colors.purple[700],
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: Colors.purple[300],
            padding: const EdgeInsets.all(20.0),
            child: const StyleBodyText('meow~'),
          ),

          Container(
            color: Colors.purple[200],
            padding: const EdgeInsets.all(20.0),
            child: const Cats(),
          ),
          Expanded(child: Image.asset('assets/img/bg.jpg', fit: BoxFit.cover)),
        ],
      ),
    );
  }
}
