import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:meta/meta.dart';

part 'network_state.dart';

class NetworkCubit extends Cubit<bool> {
  late StreamSubscription subscription;

  NetworkCubit() : super(true) {
    subscription = Connectivity().onConnectivityChanged.listen((result) {
      if (result == ConnectivityResult.none) {
        emit(false);
      } else {
        emit(true);
      }
    });
  }

  void checkNow() async {
    final result = await Connectivity().checkConnectivity();
    emit(result != ConnectivityResult.none);
  }

  @override
  Future<void> close() {
    subscription.cancel();
    return super.close();
  }
}