import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:hungry_app/features/no_internet/cubit/network_cubit.dart';
import 'package:hungry_app/hungry_app.dart';

void main() {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  runApp(BlocProvider(
    create: (context) => NetworkCubit()..checkNow(),
    child: HungryApp(),
  ));

  Future.delayed(Duration(seconds: 2), () {
    FlutterNativeSplash.remove();
  });
}
