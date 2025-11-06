import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nurseapp/features/chat-feature/cubit/chat-states.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:nurseapp/features/chat-feature/models/user_model.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;

import '../models/chat_model.dart';

class ChatCubit extends Cubit<ChatStates> {
  ChatCubit() : super(InitialChatPageStates());

  static ChatCubit get(context) => BlocProvider.of(context);
  File? chatImage;
  UserDataModel? userModel;
  var picker = ImagePicker();

//User Data
  void getUserData() {
    emit(GetUserLoadingHomePageStates());
    FirebaseFirestore.instance
        .collection('users')
        .doc(FirebaseAuth.instance.currentUser?.uid)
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

//All User
  List<UserDataModel> allUser = [];
  List<UserDataModel> alladmin = [];
  void getAllUserData() {
    emit(GetAllUserLoadingHomePageStates());
    FirebaseFirestore.instance.collection('users').snapshots().listen((value) {
      for (var element in value.docs) {
        if (element.data()['uId'] != FirebaseAuth.instance.currentUser?.uid) {
          allUser.add(UserDataModel.fromJson(element.data()));
        }
      }
      emit(GetAllUserSuccessHomePageStates());
    }).onError((onError) {
      print(onError.toString());
      emit(GetAllUserErrorHomePageStates());
    });
  }

  void getAdminData() {
    emit(GetAllUserLoadingHomePageStates());
    FirebaseFirestore.instance
        .collection('users')
        .doc('Fw6jkTjlrVhu4XbS3Gxtp4NMrYg1')
        .snapshots()
        .listen((value) {

      alladmin.add(UserDataModel.fromJson(value.data()!));
      emit(GetAllUserSuccessHomePageStates());
    }).onError((onError) {
      print(onError.toString());
      emit(GetAllUserErrorHomePageStates());
    });
  }

  Future<void> getChatImage() async {
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      chatImage = File(pickedFile.path);
      emit(SocialPostImagePickedSuccessState());
    } else {
      print('No image selected.');
      emit(SocialPostImagePickedErrorState());
    }
  }

  Future<void> sendChatImage({
    required String receiverId,
    required String dateTime,
    required String text,
    String? image,
  }) async {
    emit(UpdateUserLoadingHomePageStates());
    firebase_storage.FirebaseStorage.instance
        .ref()
        .child('chat/${Uri.file(chatImage!.path).pathSegments.last}')
        .putFile(chatImage!)
        .then((value) {
      value.ref.getDownloadURL().then((value) {
        sendMessage(
            receiverId: receiverId,
            dateTime: dateTime,
            text: text,
            image: value);
        emit(UpdateUserSuccessHomePageStates());
      }).catchError((onError) {
        print(onError.toString());
        emit(UpdateUserErrorHomePageStates());
      });
    });
  }

  List<MessageModel> messagesList = [];
  List<MessageModel> AdminList = [];


  List<MessageModel> messages = [];

  void GetMessage({required String reciverid}) {
    FirebaseFirestore.instance
        .collection('users')
        .doc(uId)
        .collection('chat')
        .doc(reciverid)
        .collection('message')
        .orderBy('dateTime',descending: false)
        .snapshots()
        .listen((event) {
      messages = [];
      for (var element in event.docs) {
        messages.add(MessageModel.fromJson(element.data()));
      }
      print('messsssssssssssssssssssage geeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeet');
      print(messages.length);
      emit(Sucessgetmessage());
    });
  }

  void removePostImage() {
    chatImage = null;

    emit(SocialRemovePostImageState());
  }

  var uId = FirebaseAuth.instance.currentUser?.uid;

  void sendMessage({
    required String receiverId,
    required String dateTime,
    required String text,
    String? image,
    String? video,
  }) {
    MessageModel massageModel = MessageModel(
      message: text,
      senderId: uId,
      receiverId: receiverId,
      time: dateTime,
      image: image ?? '',
      video: video ?? '',
    );
    // set my chats
    FirebaseFirestore.instance
        .collection('users')
        .doc(uId)
        .collection('chat')
        .doc(receiverId)
        .collection('message')
        .add(massageModel.toMap())
        .then((value) {
      print('messssssssssssssssssssssssssssage send');
      emit(SocialSendMessageSuccessState());
    }).catchError((error) {
      emit(SocialSendMessageErrorState());
    });

    // set receiver chats
    FirebaseFirestore.instance
        .collection('users')
        .doc(receiverId)
        .collection('chat')
        .doc(uId)
        .collection('message')
        .add(massageModel.toMap())
        .then((value) {
      emit(SocialSendMessageSuccessState());
    }).catchError((error) {
      emit(SocialSendMessageErrorState());
    });
  }

//users/VF2t7hHVbfUyh1tmUVGFnOFJNnV2/chat/6TPhznfECJONpN5mFPSPEn4XBJO2/massage

//admin

  void sendMessageAdmin({
    required String receiverId,
    required String dateTime,
    required String text,
    String? image,
    String? video,
  }) {
    MessageModel massageModel = MessageModel(
      message: text,
      senderId: uId,
      receiverId: receiverId,
      time: dateTime,
      image: image ?? '',
      video: video ?? '',
    );
    // set my chats
    FirebaseFirestore.instance
        .collection('users')
        .doc(uId)
        .collection('chat')
        .doc(receiverId)
        .collection('message')
        .add(massageModel.toMap())
        .then((value) {
      print('messssssssssssssssssssssssssssage send');
      emit(SocialSendMessageSuccessState());
    }).catchError((error) {
      emit(SocialSendMessageErrorState());
    });

    // set receiver chats
    FirebaseFirestore.instance
        .collection('users')
        .doc(receiverId)
        .collection('chat')
        .doc(uId)
        .collection('message')
        .add(massageModel.toMap())
        .then((value) {
      emit(SocialSendMessageSuccessState());
    }).catchError((error) {
      emit(SocialSendMessageErrorState());
    });
  }

//get
  void GetMessageAdmin({required String reciverid}) {
    FirebaseFirestore.instance
        .collection('users')
        .doc(uId)
        .collection('chat')
        .doc(reciverid)
        .collection('message')
        .orderBy('time')
        .snapshots()
        .listen((event) {
      AdminList = [];
      for (var element in event.docs) {
        AdminList.add(MessageModel.fromJson(element.data()));
      }
      print(
          'messsssssssssssssssssssage geeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeet');
// print(messages[1].text);
      print(messages.length);
      emit(Sucessgetmessage());
    });
  }
}
