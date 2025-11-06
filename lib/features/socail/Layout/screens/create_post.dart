import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nurseapp/features/socail/Layout/screens/poll_post.dart';
import 'package:nurseapp/features/socail/Layout/socail_home_page.dart';

import '../../../../my_theme.dart';
import '../cubit/social_cubit.dart';

class CreatePost extends StatefulWidget {
  CreatePost({
    Key? key,
  }) : super(key: key);

  @override
  State<CreatePost> createState() => _CreatePostState();
}

class _CreatePostState extends State<CreatePost> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  var textController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  bool _isRTL(String text) {
    final rtlRegex = RegExp(r'[\u0600-\u06FF]|[\u0750-\u077F]|[\u0590-\u05FF]');
    return rtlRegex.hasMatch(text);
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SocialCubit, SocialState>(
      listener: (context, state) {
        if (state is CreatePostSuccessStates) {
          SocialCubit.get(context).currentIndex ==0 ;
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => SocialHomePage(),
            ),
                (route) => false,
          );
        }
        },
      builder: (context, state) {
        var cubit = SocialCubit.get(context);
        return Scaffold(
          key: scaffoldKey,
          resizeToAvoidBottomInset: false,
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (state is CreatePostLoadingStates)
                      const LinearProgressIndicator(),

                    MaterialButton(
                      minWidth: double.infinity,
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          if (cubit.postImageFile == null && cubit.postCamera == null) {
                            cubit.createPost(
                              text: textController.text,
                              dataTime: DateTime.now().toString(),
                              postImage: '',
                            ).then((value) async {

                            });
                          } else {
                            cubit.createPostImage(
                              text: textController.text,
                              dataTime: DateTime.now().toString(),
                            ).then((value) {
                              if (state is CreatePostSuccessStates) {
                                Navigator.push(context, MaterialPageRoute(
                                  builder: (context) {
                                    return SocialHomePage();
                                  },
                                ));
                              }
                            });
                          }
                        }
                      },
                      color: Colors.white10,
                      child: const Text('Publish'),
                    ),
                    TextFormField(
                      textDirection: _isRTL(textController.text)
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                      controller: textController,
                      keyboardType: TextInputType.multiline,
                      onChanged: (value) {
                        setState(() {
                          textController.text == value;
                        });
                      },
                      validator: (value) {
                        if (value!.isEmpty) {
                          return '';
                        }
                        return null;
                      },
                      maxLines: null,
                      maxLength: 5000,
                      inputFormatters: <TextInputFormatter>[
                        LengthLimitingTextInputFormatter(5000),
                      ],
                      decoration: const InputDecoration(
                        hintText: 'Enter your text...',
                      ),
                    ),
                    const SizedBox(
                      height: 20.0,
                    ),
                    if (cubit.postImageFile != null || cubit.postCamera != null)
                      Card(
                        clipBehavior: Clip.antiAliasWithSaveLayer,
                        elevation: 5.0,
                        margin: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                        ),
                        child: Stack(
                          alignment: AlignmentDirectional.topEnd,
                          children: [
                            Container(
                              width: double.infinity,
                              height: 300,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  4.0,
                                ),
                                image: DecorationImage(
                                  image: FileImage(
                                      cubit.postImageFile ?? cubit.postCamera!),
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const CircleAvatar(
                                radius: 20.0,
                                child: Icon(
                                  Icons.close,
                                  size: 16.0,
                                ),
                              ),
                              onPressed: () {
                                cubit.removePostImage();
                              },
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          floatingActionButton: FloatingActionButton(
            backgroundColor: MyTheme.mainColr,
            onPressed: () {
              scaffoldKey.currentState!
                  .showBottomSheet(
                    (context) => SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height / 3,
                      child: Column(
                        children: [
                          const Spacer(),
                          MaterialButton(
                            onPressed: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) {
                                return PollScreen();
                              }));
                            },
                            child: Row(
                              children: [
                                Icon(
                                  Icons.poll_outlined,
                                ),
                                SizedBox(
                                  width: 40,
                                ),
                                Text("/Create Poll"),
                                Spacer(),
                              ],
                            ),
                          ),
                          const Divider(),
                          const SizedBox(
                            width: 4,
                          ),
                          MaterialButton(
                            onPressed: () {
                              cubit.getPostCamera();
                            },
                            child: Row(
                              children: [
                                Icon(
                                  Icons.camera,
                                ),
                                SizedBox(
                                  width: 40,
                                ),
                                Text("/Take Camera"),
                                Spacer(),
                              ],
                            ),
                          ),
                          const Divider(),
                          const SizedBox(
                            width: 4,
                          ),
                          MaterialButton(
                            onPressed: () {
                              cubit.getPostImage();
                            },
                            child: Row(
                              children: [
                                Icon(
                                  Icons.photo_library_outlined,
                                ),
                                SizedBox(
                                  width: 40,
                                ),
                                Text("/Take Image"),
                                Spacer(),
                                Spacer(),
                              ],
                            ),
                          ),
                          const Divider(),
                        ],
                      ),
                    ),
                    elevation: 7,
                  )
                  .closed
                  .then((value) {
                cubit.changeBottomSheetShow(isShow: false);
              });
            },
            child: const Icon(
              Icons.add,
            ),
          ),
        );
      },
    );
  }
}
