class ProfileModel {
  final int code;
  final String message;
  final ProfileData data;
  ProfileModel({required this.code, required this.message, required this.data});
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      code: json['code'],
      message: json['message'],
      data: ProfileData.fromJson(json['data']),
    );
  }
}

class ProfileData {
  final String name;
  final String email;
  final String image;


  ProfileData({
    required this.name,
    required this.email,
    required this.image,

  });
  factory ProfileData.fromJson(Map<String, dynamic> json) {
    return ProfileData(
      name: json['name'],
      email: json['email'],
      image: json['image'],
    );
  }
}
