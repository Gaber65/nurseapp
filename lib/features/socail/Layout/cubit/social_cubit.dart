import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:nurseapp/features/chat-feature/screens/chat-admin.dart';
import 'package:nurseapp/features/profile-feature/screens/edit-profile-screen.dart';

import '../../../../core/local/cache_helper.dart';
import '../../../../main.dart';
import '../../../../my_theme.dart';
import '../../../chat-feature/models/user_model.dart';
import '../../../chat-feature/screens/chat-screen.dart';
import '../../../comment-feature/model/comment_model.dart';
import '../../model/post_model.dart';
import '../screens/create_post.dart';
import '../screens/feeds_screen.dart';

part 'social_state.dart';

class SocialCubit extends Cubit<SocialState> {
  SocialCubit() : super(SocialInitial());
  static SocialCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;
  List<BottomNavigationBarItem> navItems = [
    BottomNavigationBarItem(
      icon: Icon(Icons.groups_2_outlined),
      label: '',
      activeIcon: Icon(
        Icons.groups,
        color: MyTheme.mainColr,
      ),
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.chat_bubble_outline),
      label: '',
      activeIcon: Icon(
        Icons.chat,
        color: MyTheme.mainColr,
      ),
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.post_add),
      label: '',
      activeIcon: Icon(
        Icons.post_add,
        color: MyTheme.mainColr,
      ),
    ),
  ];
  List<BottomNavigationBarItem> navItemsuser = [
    BottomNavigationBarItem(
      icon: Icon(Icons.groups_2_outlined),
      label: '',
      activeIcon: Icon(
        Icons.groups,
        color: MyTheme.mainColr,
      ),
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.chat_bubble_outline),
      label: '',
      activeIcon: Icon(
        Icons.chat,
        color: MyTheme.mainColr,
      ),
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.settings),
      label: '',
      activeIcon: Icon(
        Icons.settings,
        color: MyTheme.mainColr,
      ),
    ),
  ];

  void changeNavIndex(index) {
    currentIndex = index;
    emit(ChangeHomeNavIndexState());
  }

  List<Widget> screens = [
    FeedsScreen(),
    UserScreen(),
    CreatePost(),
  ];
  List<Widget> screensuser = [
    FeedsScreen(),
    AdminChatScreen(),
    EditProfileScreen(),
  ];

  List<String> title = [
    'Feeds',
    'Chat',
    'Create Post',
  ];
  List<String> titleuser = [
    'Feeds',
    'Chat',
    'Setting',
  ];

  void removePostImage() async {
    postImageFile = null;
    postCamera = null;
    emit(RemovePostImageState());
  }

  File? postImageFile;
  File? postCamera;
  var picker = ImagePicker();

  Future<void> getPostImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      postImageFile = File(pickedFile.path);
      emit(ImagePickedSuccessState());
    } else {
      debugPrint('No image selected.');
      emit(ImagePickedErrorState());
    }
  }

  Future<void> getPostCamera() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      postCamera = File(pickedFile.path);
      emit(ImagePickedSuccessState());
    } else {
      debugPrint('No image selected.');
      emit(ImagePickedErrorState());
    }
  }

  bool isButtonSheetShown = false;

  void changeBottomSheetShow({
    required bool isShow,
  }) {
    isButtonSheetShown = isShow;
    emit(AppChangeBottomSheetState());
  }

  Future<void> createPost({
    required String postImage,
    required String text,
    required String dataTime,
  }) async {
    List<Map> emptyList = [];

    emit(CreatePostLoadingStates());
    PostModel model = PostModel(
      name: userModel!.name,
      text: text,
      dateTime: dataTime,
      image: userModel!.image,
      questionPoll: emptyList,
      uId: CacheHelper.getData(key: 'uId'),
      postImage: postImage,
      isClick: false,
    );
    await FirebaseFirestore.instance
        .collection('posts')
        .add(model.toMap())
        .then((value) {
      emit(CreatePostSuccessStates());
    }).catchError((error) {
      emit(CreatePostErrorStates(error.toString()));
    });
  }

  Future<void> createPostImage({
    required String text,
    required String dataTime,
  }) async {
    if (postCamera == null) {
      emit(CreatePostLoadingStates());
      firebase_storage.FirebaseStorage.instance
          .ref()
          .child('posts/${Uri.file(postImageFile!.path).pathSegments.last}')
          .putFile(postImageFile!)
          .then((value) {
        value.ref.getDownloadURL().then((value) {
          print(value);
          createPost(
            text: text,
            dataTime: dataTime,
            postImage: value,
          );
          emit(CreatePostSuccessStates());
        }).catchError((error) {
          emit(CreatePostErrorStates(error.toString()));
        });
      }).catchError((error) {
        emit(CreatePostErrorStates(error.toString()));
      });
    }

    if (postImageFile == null) {
      emit(CreatePostLoadingStates());
      firebase_storage.FirebaseStorage.instance
          .ref()
          .child('posts/${Uri.file(postCamera!.path).pathSegments.last}')
          .putFile(postCamera!)
          .then((value) {
        value.ref.getDownloadURL().then((value) {
          print(value);
          createPost(
            text: text,
            dataTime: dataTime,
            postImage: value,
          );
          emit(CreatePostSuccessStates());
        }).catchError((error) {
          emit(CreatePostErrorStates(error.toString()));
        });
      }).catchError((error) {
        emit(CreatePostErrorStates(error.toString()));
      });
    }
  }

  Future<void> createPostPoll({
    required String title,
    required List<Map> list,
    required String dateTime,
  }) async {
    emit(CreatePostLoadingStates());
    PostModel poll = PostModel(
      text: title,
      questionPoll: list,
      name: userModel!.name,
      uId: uId,
      image: userModel!.image,
      dateTime: dateTime,
      isClick: false,
      postImage: '',
    );
    await FirebaseFirestore.instance
        .collection('posts')
        .add(poll.toMap())
        .then((value) {
      print(
          '${userModel!.name}nammmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmme');
      emit(CreatePostSuccessStates());
    }).catchError((error) {
      print(
          '${error}sdffffffffffffffffffffffffffffffffffffffffffffffffffffffff');
      emit(CreatePostErrorStates(error.toString()));
    });
  }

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

  int index = 0;
  List<String> postId = [];
  List<int> likes = [];
  List<PostModel> posts = [];
  List<PostModel> pinPosts = [];

  Future<void> getPosts() async {
    emit(GetPostsLoadingHomePageStates());
    FirebaseFirestore.instance
        .collection('posts')
        .orderBy("dateTime", descending: true)
        .snapshots()
        .listen(
      (value) {
        pinPosts = [];
        posts = [];
        emit(GetPostsSuccessHomePageStates());
        for (var element in value.docs) {
          posts.add(PostModel.fromJson(element.data()));
          print(
              '********************  ${element.data()}  ******************** ');
          postId.add(element.id);
        }
        for (var element in value.docs) {
          element.reference
              .collection('comment')
              .orderBy("dateTime", descending: true)
              .get()
              .then((value) {
            comment.add(value.docs.length);
            SubcommentId.add(element.id);
            print(
                'subbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb herre');
            print(SubcommentId);
          }).catchError((onError) {});
        }
        for (var element in value.docs) {
          element.reference.collection('likes').snapshots().listen((value) {
            likes.add(value.docs.length);
            postId.add(element.id);
          }).onError((error) {});
        }
      },
    ).onError((onError) {
      emit(GetPostsErrorHomePageStates(onError.toString()));
    });

    FirebaseFirestore.instance
        .collection('pinPosts')
        .orderBy("dateTime", descending: true)
        .snapshots()
        .listen(
      (value) {
        emit(GetPostsSuccessHomePageStates());
        print(value.toString());
        for (var element in value.docs) {
          pinPosts.add(PostModel.fromJson(element.data()));
          print(
              '********************  ${element.data()}  ******************** ');

          element.reference.collection('likes').snapshots().listen((value) {
            likes.add(value.docs.length);
            postId.add(element.id);
          }).onError((error) {});
        }
        for (var element in value.docs) {
          element.reference
              .collection('comment')
              .orderBy("dateTime", descending: true)
              .get()
              .then((value) {
            comment.add(value.docs.length);
            SubcommentId.add(element.id);
            print(
                'subbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb herre');
            print(SubcommentId);
          }).catchError((onError) {});
        }
      },
    ).onError((onError) {
      emit(GetPostsErrorHomePageStates(onError.toString()));
    });
  }

  Future<void> showAnswer({
    required bool isClick,
    required String postId,
  }) async {
    emit(ShowAnswerLoadingState());
    isClick = !isClick;
    await FirebaseFirestore.instance.collection('posts').doc(postId).update({
      "isClick": isClick,
    }).then((value) {
      emit(ShowAnswerSuccessState());
    }).catchError((onError) {
      emit(ShowAnswerErrorState());
    });
  }

  Future<void> showAnswerPin({
    required bool isClick,
    required String postId,
  }) async {
    emit(ShowAnswerLoadingState());
    isClick = !isClick;
    await FirebaseFirestore.instance.collection('pinPosts').doc(postId).update({
      "isClick": isClick,
    }).then((value) {
      emit(ShowAnswerSuccessState());
    }).catchError((onError) {
      emit(ShowAnswerErrorState());
    });
  }

  Future<void> removePost(String postId) async {
    emit(DeleteLoadingPostState());
    await FirebaseFirestore.instance
        .collection('posts')
        .doc(postId)
        .delete()
        .then((value) {
      emit(DeletePostState());
    });

    await FirebaseFirestore.instance
        .collection('pinPosts')
        .doc(postId)
        .delete()
        .then((value) {
      emit(DeletePostState());
    });
  }

  Future<void> createPinPost(PostModel postModel, String postId) async {
    await FirebaseFirestore.instance
        .collection('pinPosts')
        .doc(postId)
        .set(postModel.toMap())
        .then((value) {
      emit(PinPostState());
    });
  }

  void likePosts(String postId) {
    FirebaseFirestore.instance
        .collection('posts')
        .doc(postId)
        .collection('likes')
        .doc(userModel!.uId)
        .set({'like': true}).then((value) {
      emit(LikePostsSuccessHomePageStates());
    }).catchError((onError) {
      emit(LikePostsErrorHomePageStates());
    });

    FirebaseFirestore.instance
        .collection('pinPosts')
        .doc(postId)
        .collection('likes')
        .doc(userModel!.uId)
        .set({'like': true}).then((value) {
      emit(LikePostsSuccessHomePageStates());
    }).catchError((onError) {
      emit(LikePostsErrorHomePageStates());
    });
  }

  List<dynamic> comment = [];
  UserDataModel? userModel;

  CommentModel? commentModel;

  void commentPostDetails(
      {required String comment,
      required String commentId,
      required String dataTime}) {
    emit(CommentLoadingState());
    CommentModel commentModel = CommentModel(
        commentId: commentId,
        name: userModel!.name,
        uid: uId,
        image: userModel!.image == ''
            ? 'https://img.freepik.com/premium-vector/3d-realistic-person-vector-illustration_156780-137.jpg?size=626&ext=jpg&ga=GA1.1.710542837.1687889462&semt=sph'
            : userModel!.image,
        text: comment,
        dataTime: dataTime);
    FirebaseFirestore.instance
        .collection('posts')
        .doc(commentId)
        .collection('comments')
        .doc()
        .set(commentModel.toMap())
        .then((value) {
      print('commmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmment');
      emit(CommentSuccessState());
    }).catchError((error) {
      emit(CommentErrorState());
    });
  }

  List<CommentModel> commentPost = [];
  List<String> SubcommentId = [];
  void getComment({required String postId}) {
    FirebaseFirestore.instance
        .collection('posts')
        .doc(postId)
        .collection('comments')
        .snapshots()
        .listen((event) {
      commentPost = [];
      event.docs.forEach((element) {
        commentPost.add(CommentModel.fromJson(element.data()));
      });
      for (var element in event.docs) {
        element.reference.collection('comment').get().then((value) {
          SubcommentId.add(element.id);
        }).catchError((onError) {});
      }
      print(
          'subbbbbbbbbbbbbComeeeeeeeeeeeeeeeeeeeenttttttttttttttttttttttttttttttttttttttttt donnnnnnnnnne');
      print(SubcommentId.toString());
      // print(messages[1].text);
      print(commentPost.length);
      emit(SuccessGetComment());
    });
  }

  //Sub Comment
  void SubcommentPostDetails(
      {required String comment,
      required String subcommentId,
      required String commentid,
      required String dataTime}) {
    emit(CommentLoadingState());
    CommentModel commentModel = CommentModel(
        commentId: subcommentId,
        name: userModel!.name == '' ? 'user' : userModel!.name,
        uid: uId,
        image: userModel!.image == ''
            ? 'https://img.freepik.com/premium-vector/3d-realistic-person-vector-illustration_156780-137.jpg?size=626&ext=jpg&ga=GA1.1.710542837.1687889462&semt=sph'
            : userModel!.image,
        text: comment,
        dataTime: dataTime);
    FirebaseFirestore.instance
        .collection('posts')
        .doc(commentid)
        .collection('comments')
        .doc(subcommentId)
        .collection('subcomments')
        .doc()
        .set(commentModel.toMap())
        .then((value) {
      print('subbbbbbcommmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmment');
      emit(CommentSuccessState());
    }).catchError((error) {
      emit(CommentErrorState());
    });
  }

  List<CommentModel> subcommentPost = [];
  void getSubComment({required String subid, required String commentid}) {
    FirebaseFirestore.instance
        .collection('posts')
        .doc(commentid)
        .collection('comments')
        .doc(subid)
        .collection('subcomments')
        .orderBy('dataTime')
        .snapshots()
        .listen((event) {
      subcommentPost = [];
      event.docs.forEach((element) {
        subcommentPost.add(CommentModel.fromJson(element.data()));
      });
      print('Comeeeeeeeeeeeeeeeeeeeent donnnnnnnnnne');
      // print(messages[1].text);
      print(subcommentPost.length);
      emit(SuccessGetComment());
    });
  }



  bool isTextPostShow = false;

  void changTextPostShow() {
    isTextPostShow =! isTextPostShow;
    emit(AppChangeBottomSheetState());
  }
}
