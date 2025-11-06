
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nurseapp/features/profile-feature/cubit/profile-state.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:nurseapp/main.dart';

import '../../chat-feature/models/user_model.dart';

class ProfileCubit extends Cubit<ProfileStates>{
  ProfileCubit() : super(InitialProfilePageStates());
  static ProfileCubit get(context) => BlocProvider.of(context);

  IconData suffix = Icons.visibility_outlined;
  bool isPassword = true;
  UserDataModel userModel = UserDataModel(uId: FirebaseAuth.instance.currentUser!.uid, name: '', phone: '', email: '',deviceToken: getToken);
  File? imageProfile;
  var uId=FirebaseAuth.instance.currentUser?.uid;
  var picker = ImagePicker();
  void changePasswordVisibility() {
    isPassword = !isPassword;
    suffix =
    isPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined;
    emit(ChangePasswordVisibilityState());
  }
  //get user data
  void getUserData() {
    emit(GetUserLoadingHomePageStates());
    FirebaseFirestore.instance
        .collection('users')
        .doc(uId)
        .snapshots()
        .listen((value) {
      print(value.data());
      userModel = UserDataModel.fromJson(value.data()!);
      emit(GetUserSuccessHomePageStates());
    }).onError((onError) {
      print(onError.toString());
      emit(GetUserErrorHomePageStates());
    });
  }
  //update profile
  Future<void> updateProfile() async {
    emit(UpdateUserLoadingHomePageStates());
    firebase_storage.FirebaseStorage.instance
        .ref()
        .child('users/${Uri.file(imageProfile!.path).pathSegments.last}')
        .putFile(imageProfile as File)
        .then((value) {
      value.ref.getDownloadURL().then((value) {
        updateUserData(
            name: userModel.name!,
            phone: userModel.phone!,
          email: userModel.email!,
            image: value,
            cover: userModel.cover);
        emit(UpdateUserSuccessHomePageStates());
      }).catchError((onError) {
        print(onError.toString());
        emit(UpdateUserErrorHomePageStates());
      });
    });
  }
  Future<void> updateUserData({
    required String name,
    required String phone,
    required String email,
    String? cover,
    String? image,
  }) async {
    emit(UpdateUserLoadingHomePageStates());
    userModel = UserDataModel(
      email: email==''?userModel.email:email,
      name:  name==''?userModel.name:name,
      phone:  phone==''?userModel.phone:phone,
      uId: uId!,
      deviceToken: getToken,
      image: image ?? userModel.image,
      cover: cover ?? userModel.cover,

    );

    await FirebaseFirestore.instance
        .collection('users')
        .doc(userModel.uId)
        .update(userModel.toMap())
        .then((value) {
      getUserData();

      emit(UpdateUserSuccessHomePageStates());
    }).catchError((onError) {
      print(onError.toString());
      emit(UpdateUserErrorHomePageStates());
    });
  }

  Future<void> getProfileImage() async {
    final pickerFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickerFile != null) {
      imageProfile = File(pickerFile.path);
      emit(ProfileImageSuccessState());
    } else {
      print('No image selected');
      emit(ProfileImageErrorState());
    }
  }
}