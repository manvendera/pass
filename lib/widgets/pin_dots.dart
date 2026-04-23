import 'package:flutter/material.dart';

class PinDots extends StatelessWidget {
  final int pinLength;
  final int maxLength;

  const PinDots({super.key, required this.pinLength, required this.maxLength});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(maxLength, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 8.0),
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: index < pinLength ? Colors.tealAccent : Colors.transparent,
            border: Border.all(color: Colors.tealAccent, width: 2),
          ),
        );
      }),
    );
  }
}
