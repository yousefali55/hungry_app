part of 'get_profile_data_cubit.dart';

@immutable
sealed class GetProfileDataState {}

final class GetProfileDataInitial extends GetProfileDataState {}
final class GetProfileDataLoading extends GetProfileDataState {}
final class GetProfileDataSuccess extends GetProfileDataState {
  final ProfileData profileData;
  GetProfileDataSuccess({required this.profileData});
}
final class GetProfileDataError extends GetProfileDataState {
  final String message;
  GetProfileDataError({required this.message});
}
