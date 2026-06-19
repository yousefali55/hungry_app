import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry_app/features/no_internet/cubit/network_cubit.dart';
import 'package:hungry_app/features/no_internet/no_internet_screen.dart';

class AppWrapper extends StatelessWidget {
  final Widget child;

  const AppWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NetworkCubit, bool>(
      builder: (context, isConnected) {
        return Stack(
          children: [
            child,

            if (!isConnected)
              const NoInternetScreen(),
          ],
        );
      },
    );
  }
}