import 'package:bloc/bloc.dart';
import 'package:hungry_app/features/profile/data/prodile_repository.dart';
import 'package:hungry_app/features/profile/models/profile_model.dart';
import 'package:meta/meta.dart';

part 'get_profile_data_state.dart';

class GetProfileDataCubit extends Cubit<GetProfileDataState> {
  GetProfileDataCubit() : super(GetProfileDataInitial());
  Future<void> getProfileData() async {
    emit(GetProfileDataLoading());
    try {
      final profileData = await ProfileRepository().getProfile();
      print('Profile done...........');
      emit(GetProfileDataSuccess(profileData: profileData));
    } catch (e) {
      print(e);
      emit(GetProfileDataError(message: e.toString()));
    }
  }
}
