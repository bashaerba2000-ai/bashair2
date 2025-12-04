import 'package:flutter/material.dart';

class CustomChip extends StatelessWidget {
  final String text;

  const CustomChip(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(text),
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
    );
  }
}