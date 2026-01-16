import 'package:flutter/material.dart';

class InternetStatusIndicator extends StatelessWidget {
  const InternetStatusIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Divider(height: 8, thickness: 8, color: Colors.red),
    );
  }
}
