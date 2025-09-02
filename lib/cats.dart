import 'package:flutter/material.dart';
import 'package:my_app/style_body_text.dart';
import 'package:my_app/style_button_text.dart';

class Cats extends StatefulWidget {
  const Cats({super.key});

  @override
  State<Cats> createState() => _CatsState();
}

class _CatsState extends State<Cats> {
  int catCount = 0;
  int catsCount = 0;

  void increaseCat() {
    setState(() {
      if (MediaQuery.of(context).orientation == Orientation.portrait &&
          catCount < 5) {
        catCount++;
      } else if (MediaQuery.of(context).orientation == Orientation.landscape &&
          catCount < 21) {
        catCount++;
      }
    });
  }

  void increaseCats() {
    setState(() {
      if (MediaQuery.of(context).orientation == Orientation.portrait &&
          catsCount < 3) {
        catsCount++;
      } else if (MediaQuery.of(context).orientation == Orientation.landscape &&
          catsCount < 16) {
        catsCount++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const StyleBodyText('Cat? '),
            for (int i = 0; i < catCount; i++) const StyleBodyText('Cat.'),
            Image.asset('assets/img/cat.jpg', width: 100),
            const Expanded(child: SizedBox()),
            FilledButton(
              onPressed: increaseCat,
              child: const StyleButtonText('yes'),
            ),
          ],
        ),
        Row(
          children: [
            const StyleBodyText('Cats? '),
            for (int i = 0; i < catsCount; i++) const StyleBodyText('Cats!'),
            Image.asset('assets/img/cats.jpg', width: 100),
            const Expanded(child: SizedBox()),
            FilledButton(
              onPressed: increaseCats,
              child: const StyleButtonText('yes'),
            ),
          ],
        ),
      ],
    );
  }
}
