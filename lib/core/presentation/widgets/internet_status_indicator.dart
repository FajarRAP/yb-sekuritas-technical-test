import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/internet_cubit.dart';

class InternetStatusIndicator extends StatelessWidget {
  const InternetStatusIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InternetCubit, bool>(
      builder: (context, isConnected) {
        final height = MediaQuery.viewPaddingOf(context).bottom;

        return Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Divider(
            height: height,
            thickness: height,
            color: isConnected ? Colors.green : Colors.red,
          ),
        );
      },
    );
  }
}
