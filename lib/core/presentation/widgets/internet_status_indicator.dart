import 'package:flutter/material.dart';

class InternetStatusIndicator extends StatelessWidget {
  const InternetStatusIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Divider(
        height: MediaQuery.viewPaddingOf(context).bottom,
        thickness: MediaQuery.viewPaddingOf(context).bottom,
        color: Colors.red,
      ),
    );
  }
}
