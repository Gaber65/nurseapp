import 'package:equatable/equatable.dart';

class UserDataModel extends Equatable {
  final String uId;
  final String name;
  final String email;
  final String phone;
  final String image;
  final String cover;
  final dynamic deviceToken;

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'image': image,
      'uId': uId,
      'cover': cover,
      'deviceToken': deviceToken,
    };
  }

  const UserDataModel({
    required this.uId,
    required this.name,
    required this.email,
    required this.deviceToken,
    required this.phone,
    this.image = '',
    this.cover = '',
  });
  factory UserDataModel.fromJson(Map<String, dynamic> json) {
    return UserDataModel(
      email: json['email'],
      name: json['name'],
      phone: json['phone'],
      uId: json['uId'],
      image: json['image'],
      cover: json['cover'],
      deviceToken: json['deviceToken'],
    );
  }

  @override
  List<Object> get props => [
        uId,
        name,
        email,
        phone,
        image,
        cover,
        deviceToken,
      ];
}
