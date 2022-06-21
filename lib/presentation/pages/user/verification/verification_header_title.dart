import 'package:flutter/material.dart';

class VerificationHeaderTitle extends StatelessWidget {
  final String title;
  const VerificationHeaderTitle(
    this.title, {
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
        horizontal: 20,
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          height: 30 / 22,
        ),
      ),
    );
  }
}
