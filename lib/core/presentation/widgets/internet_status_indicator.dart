import 'package:flutter/material.dart';

class InternetStatusIndicator extends StatelessWidget {
  const InternetStatusIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: Colors.red, shape: .circle),
      width: 20,
      height: 20,
    );
  }
}
