import 'package:flutter/material.dart';

typedef OnClick = void Function(int);

class OnPlayClicked extends StatelessWidget {
  String symbolText;
  OnClick onClick;
  int index;

  OnPlayClicked({
    super.key,
    required this.symbolText,
    required this.onClick,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onClick(index);
      },

      child:
          symbolText.isEmpty
              ? SizedBox(height: double.infinity)
              : Image.asset("assets/images/$symbolText.png"),
    );
  }
}
