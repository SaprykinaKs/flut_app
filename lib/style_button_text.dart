import 'package:flutter/material.dart';

class StyleButtonText extends StatelessWidget {
  const StyleButtonText(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: TextStyle(color: Colors.white, fontSize: 14));
  }
}
