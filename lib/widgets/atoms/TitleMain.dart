import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TitleMain extends StatelessWidget {
  final String title;

  const TitleMain({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 70),
      ],
    );
  }
}
