import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nurseapp/features/register/cubit/register_states.dart';
import 'package:nurseapp/main.dart';

import '../../chat-feature/models/user_model.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitialState());
  static RegisterCubit get(context) => BlocProvider.of(context);
  String? adminEmail;
  void userRegister({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    emit(LoadingRegisterState());
    FirebaseAuth.instance
        .createUserWithEmailAndPassword(
      email: email,
      password: password,
    )
        .then((value) {
      print(value.user!.email);
      print(value.user!.uid);
      userCreate(
        email: email,
        name: name,
        phone: phone,
        uId: FirebaseAuth.instance.currentUser!.uid,
      );
    }).catchError((onError) {
      emit(ErrorRegisterState());
      print(onError.toString());
    });
  }

  void userCreate({
    required String email,
    required String name,
    required String phone,
    required String uId,
  }) async {
    UserDataModel model = UserDataModel(
      email: email,
      name: name,
      phone: phone,
      uId: uId,
      image:
          'https://th.bing.com/th/id/R.0ca63da31834bd7f000acdb43f1a4d8f?rik=qvP5nfTg3%2fFrjg&riu=http%3a%2f%2fthe-skill-factory.com%2fwp-content%2fuploads%2f2019%2f11%2fblank-profile-picture-png-6-1.jpg&ehk=Kfo7bkcUpALnrqkxrSGxxKGbyEDBsh9uJikAkpsdQ4c%3d&risl=&pid=ImgRaw&r=0',
      cover:
          'https://th.bing.com/th/id/OIP.ijtcUIjnGO9MCM_HId6jhAAAAA?pid=ImgDet&rs=1',
      deviceToken: getToken,
    );
    FirebaseFirestore.instance
        .collection('users')
        .doc(uId)
        .set(model.toMap())
        .then((value) {
      emit(SuccessCreateUserState(model.uId));
    }).catchError((onError) {
      print(
          'asdddddddddddddddddddddddddddddddddddddddddddddd${onError.toString()}');
      emit(ErrorCreateUserState());
    });
  }

  IconData suffix = Icons.visibility_outlined;
  bool isPassword = false;

  void changePasswordVisibility() {
    isPassword = !isPassword;
    suffix =
        isPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined;
    emit(ChangePasswordVisibilityState());
  }

  //admin
  void adminCreate({
    required String email,
    required String name,
    required String phone,
    required String uId,
    required String password,
  }) async {
    UserDataModel model = UserDataModel(
        email: email,
        name: name,
        phone: phone,
        uId: FirebaseAuth.instance.currentUser!.uid,
        image:
            'https://img.freepik.com/free-vector/technology-services-illustration_24877-52377.jpg?size=626&ext=jpg&ga=GA1.2.710542837.1687889462&semt=sph',
        cover:
            'https://th.bing.com/th/id/OIP.ijtcUIjnGO9MCM_HId6jhAAAAA?pid=ImgDet&rs=1',
        deviceToken: getToken);
    FirebaseFirestore.instance
        .collection('admin')
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .set(model.toMap())
        .then((value) {
      print('adddddddddddddddddddddddddddddddddddddmin');
      emit(SuccessCreateadminState(model.uId));
    }).catchError((onError) {
      print(
          'asdddddddddddddddddddddddddddddddddddddddddddddd${onError.toString()}');
      emit(ErrorCreateUserState());
    });
  }

  void adminRegister({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    FirebaseAuth.instance
        .createUserWithEmailAndPassword(
      email: email,
      password: password,
    )
        .then((value) {
      print(value.user!.email);
      print(value.user!.uid);
      adminCreate(
          email: email,
          name: name,
          phone: phone,
          uId: FirebaseAuth.instance.currentUser!.uid,
          password: password);
      emit(SuccessCreateadminState(FirebaseAuth.instance.currentUser!.uid));
    }).catchError((onError) {
      emit(ErrorRegisterState());
      print(onError.toString());
    });
  }
}
