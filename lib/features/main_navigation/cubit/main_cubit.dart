import 'package:bloc/bloc.dart';

part 'main_state.dart';

class MainCubit extends Cubit<MainState> {
  MainCubit()
      : super(
          const MainState(
            currentIndex: 0,
          ),
        );

  void changeTab(int index) {
    emit(
      state.copyWith(
        currentIndex: index,
      ),
    );
  }
}
