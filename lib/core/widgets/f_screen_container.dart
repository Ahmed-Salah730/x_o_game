import 'package:flutter/material.dart';

class FScreenContainer extends StatelessWidget {
  String imagePath;

  FScreenContainer({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.all(16),
      width: 164,
      height: 164,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Image.asset(imagePath),
    );
  }
}
