import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nurseapp/features/comment-feature/screens/sub-comment-screen.dart';
import 'package:nurseapp/features/socail/Layout/cubit/social_cubit.dart';

class SubCommentScreen extends StatelessWidget {
  dynamic subcommentId;
  dynamic commentid;

  SubCommentScreen({
    required this.subcommentId,
    required this.commentid
  });
  var now = DateTime.now();

  TextEditingController textController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => SocialCubit()..getUserData()..getSubComment(subid: subcommentId,commentid: commentid),
        child: BlocConsumer<SocialCubit, SocialState>(
          listener: (context, state) {},
          builder: (context, state) {
            var cubit = SocialCubit.get(context);

            return Scaffold(
              appBar: AppBar(
                title: Text('Replies'),
              ),
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, index) {
                        print(cubit.subcommentPost.length);
                        print(
                            'lennnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn');
                        return buildCommentItem(cubit, index, context);
                      },
                      separatorBuilder: (context, index) => const SizedBox(
                        height: 20,
                      ),
                      itemCount: cubit.subcommentPost.length,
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
                              cubit.SubcommentPostDetails(
                                commentid: commentid,
                                  comment: textController.text,
                                  subcommentId: subcommentId,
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
              CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(cubit.subcommentPost[index].image!)),

              Container(
                width: MediaQuery.of(context).size.width - 100,
                height: MediaQuery.of(context).size.height/9,
                decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cubit.subcommentPost[index].name!,
                        style: GoogleFonts.eduNswActFoundation(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      Row(
                        children: [
                          Text(cubit.subcommentPost[index].text!,
                          overflow: TextOverflow.ellipsis,

                            softWrap: false,
                            textAlign: TextAlign.center,),
                          Spacer(),
                          Text(
                            cubit.subcommentPost[index].dataTime!.substring(0, 11),
                            style: TextStyle(
                                fontSize: 12, color: Colors.grey.shade700),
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
