import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nurseapp/features/comment-feature/screens/sub-comment-screen.dart';
import 'package:nurseapp/features/socail/Layout/cubit/social_cubit.dart';
import 'package:nurseapp/features/socail/Layout/screens/feeds_screen.dart';
import 'package:nurseapp/features/socail/Layout/socail_home_page.dart';

class CommentsScreen extends StatelessWidget {
  CommentsScreen({
    required this.commentId,
  });
  var now = DateTime.now();

  TextEditingController textController = TextEditingController();
  String? commentId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => SocialCubit()
          ..getUserData()
          ..getComment(postId: commentId!),
        child: BlocConsumer<SocialCubit, SocialState>(
          listener: (context, state) {},
          builder: (context, state) {
            var cubit = SocialCubit.get(context);
            print(cubit.commentPost.length);
            print(commentId);
            print('lennnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn');
            return Scaffold(
              appBar: AppBar(
                title: Text('Comments'),
              ),
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, index) {
                        print(cubit.commentPost.length);
                        print(
                            'lennnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn');
                        return buildCommentItem(cubit, index, context);
                      },
                      separatorBuilder: (context, index) {
                        return const SizedBox(
                          height: 20,
                        );
                      },
                      itemCount: cubit.commentPost.length,
                      shrinkWrap: true,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 50,
                      child: TextField(
                        controller: textController,
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            onPressed: () {
                              cubit.commentPostDetails(
                                  comment: textController.text,
                                  commentId: commentId!,
                                  dataTime: now.toString());
                              textController.clear();
                            },
                            icon: const Icon(
                              Icons.send,
                              size: 16,
                            ),
                          ),
                          // prefixIcon: Padding(
                          //   padding: const EdgeInsets.all(4),
                          //   child: ClipRRect(
                          //     borderRadius:
                          //         BorderRadiusDirectional.circular(100),
                          //     child: Image(
                          //       image: NetworkImage(cubit.commentModel!.image!),
                          //       fit: BoxFit.cover,
                          //       height: 30,
                          //       width: 30,
                          //     ),
                          //   ),
                          // ),
                          border: const OutlineInputBorder(),
                          labelText: "Add comment..",
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ));
  }

  Column buildCommentItem(SocialCubit cubit, int index, context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              CircleAvatar(radius: 35, backgroundImage: NetworkImage('')),
              Container(
                width: MediaQuery.of(context).size.width - 100,
                height: 105,
                decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cubit.commentPost[index].name!,
                        style: GoogleFonts.eduNswActFoundation(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(cubit.commentPost[index].text!),
                          Column(
                            children: [
                              Text(
                                cubit.commentPost[index].dataTime!
                                    .substring(0, 11),
                                style: TextStyle(
                                    fontSize: 12, color: Colors.grey.shade700),
                              ),
                              TextButton(
                                  onPressed: () {
                                    Navigator.push(context,
                                        MaterialPageRoute(builder: (context) {
                                      return SubCommentScreen(
                                        subcommentId: cubit.SubcommentId[index],
                                        commentid:
                                            cubit.commentPost[index].commentId,
                                      );
                                    }));
                                  },
                                  child: Text('Reply..'))
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
