import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import '../../../../main.dart';
import '../../../comment-feature/screens/comments_screen.dart';
import '../../model/post_model.dart';
import '../cubit/social_cubit.dart';

class FeedsScreen extends StatelessWidget {
  const FeedsScreen({Key? key}) : super(key: key);

  bool _isRTL(String text) {
    final rtlRegex = RegExp(r'[\u0600-\u06FF]|[\u0750-\u077F]|[\u0590-\u05FF]');
    return rtlRegex.hasMatch(text);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SocialCubit, SocialState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        var cubit = SocialCubit.get(context);
        return DefaultTabController(
          animationDuration: const Duration(milliseconds: 400),
          length: 2,
          child: Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(30),
                  ),
                ),
                bottom: const PreferredSize(
                  preferredSize: Size.fromHeight(10),
                  child: TabBar(
                    isScrollable: true,
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.black,
                    indicatorColor: Colors.white,
                    tabs: <Widget>[
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Tab(
                          icon: Icon(
                            CupertinoIcons.news,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Tab(
                          icon: Icon(
                            CupertinoIcons.map_pin,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              body: TabBarView(
                children: [
                  ConditionalBuilder(
                    condition: cubit.posts.isNotEmpty && cubit.likes.isNotEmpty,
                    builder: (context) {
                      return ListView.separated(
                        itemBuilder: (context, index) => buildPostItem(
                          context,
                          cubit.posts[index],
                          index,
                          cubit,
                        ),
                        separatorBuilder: (context, index) {
                          return const SizedBox(
                            height: 12,
                          );
                        },
                        itemCount: cubit.posts.length,
                      );
                    },
                    fallback: (context) {
                      if (cubit.posts.isNotEmpty) {
                        return const Center(
                          child: LinearProgressIndicator(),
                        );
                      } else {
                        return Center(
                          child: CachedNetworkImage(
                              imageUrl:
                                  'https://img.freepik.com/premium-vector/online-doctor-consultation-with-doctor-via-internet-flat-style-vector-illustration_569023-320.jpg?w=740'),
                        );
                      }
                    },
                  ),
                  ConditionalBuilder(
                    condition: cubit.pinPosts.isNotEmpty,
                    builder: (context) {
                      return ListView.separated(
                        itemBuilder: (context, index) => buildPostItem(
                          context,
                          cubit.pinPosts[index],
                          index,
                          cubit,
                        ),
                        separatorBuilder: (context, index) {
                          return const SizedBox(
                            height: 12,
                          );
                        },
                        itemCount: cubit.pinPosts.length,
                      );
                    },
                    fallback: (context) {
                      if (cubit.pinPosts.isNotEmpty) {
                        return const Center(
                          child: LinearProgressIndicator(),
                        );
                      } else {
                        return Center(
                          child: CachedNetworkImage(
                              imageUrl:
                                  'https://img.freepik.com/premium-vector/pinned-paper-note-empty-reminder-attach-with-push-pin_533410-2854.jpg?size=626&ext=jpg&uid=R78903714&ga=GA1.2.798062041.1678310296&semt=ais'),
                        );
                      }
                    },
                  ),
                ],
              )),
        );
      },
    );
  }

  Widget buildPostItem(
    context,
    PostModel model,
    index,
    SocialCubit cubit,
  ) =>
      Card(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        elevation: 5.0,
        margin: const EdgeInsets.symmetric(
          horizontal: 8.0,
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 25.0,
                    backgroundImage: NetworkImage(
                      model.image.toString(),
                    ),
                  ),
                  const SizedBox(
                    width: 15.0,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              model.name.toString(),
                              style: const TextStyle(
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(
                              width: 5.0,
                            ),
                          ],
                        ),
                        Text(
                          model.dateTime.toString().substring(0, 10),
                          style: Theme.of(context).textTheme.caption?.copyWith(
                                height: 1.4,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: 15.0,
                  ),
                  PopupMenuButton<int>(
                    itemBuilder: (context) => [
                      if (model.uId == uId)
                        PopupMenuItem(
                          value: 1,
                          onTap: () {
                            cubit.removePost(cubit.postId[index]);
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Success Remove')));
                          },
                          child: const Row(
                            children: [
                              Text('Remove post'),
                              Spacer(),
                              Icon(Icons.remove)
                            ],
                          ),
                        ),
                      PopupMenuItem(
                        value: 2,
                        onTap: (){
                          cubit.createPinPost(model, cubit.postId[index]);

                        },
                        child: const Row(
                          children: [
                            Text('Saved post'),
                            Spacer(),
                            Icon(Icons.bookmark_border_outlined)
                          ],
                        ),
                      ),
                    ],
                    icon: const Icon(
                      Icons.more_horiz,
                    ),
                    offset: const Offset(0, 20),
                  )
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 15.0,
                ),
                child: Container(
                  width: double.infinity,
                  height: 1.0,
                  color: Colors.grey[300],
                ),
              ),

              if(model.text!.length < 500)
              Text(
                model.text.toString(),
                maxLines: 6,
                style: Theme.of(context).textTheme.subtitle1,
              ),

              if(!cubit.isTextPostShow)
              if(model.text!.length > 500)
                Text(
                  model.text.toString(),
                  maxLines: 6,
                  style: Theme.of(context).textTheme.subtitle1,
                ),


              if(model.text!.length > 500 )
                IconButton(
                  onPressed: () {
                    cubit.changTextPostShow();
                  },
                  icon:cubit.isTextPostShow ?const Icon(Icons.keyboard_arrow_up_rounded) :const Icon(Icons.keyboard_arrow_down)
                ),
              if(cubit.isTextPostShow)
                Text(
                  model.text.toString(),
                  style: Theme.of(context).textTheme.subtitle1,
                ),

              const SizedBox(
                height: 12,
              ),
              if (model.postImage != '')
                Container(
                  height: 400.0,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: NetworkImage(model.postImage.toString()),
                          fit: BoxFit.cover)),
                ),
              if (model.questionPoll!.length > 0)
                SizedBox(
                  height: model.isClick ? 300 : 210,
                  child: ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () async {
                          await cubit.showAnswer(
                            isClick: model.isClick,
                            postId: cubit.postId[index],
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: model.isClick
                                  ? model.questionPoll![index].values.first
                                      ? Colors.green
                                      : Colors.red
                                  : Colors.grey,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 10,
                                      child: CircleAvatar(
                                        radius: 8,
                                        backgroundColor: Colors.white,
                                        child: CircleAvatar(
                                          radius: 6,
                                          backgroundColor: model.isClick
                                              ? Colors.white
                                              : Colors.blue,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Text(model.questionPoll![index].keys.join())
                                  ],
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                if (model.isClick)
                                  Divider(
                                    thickness: 4,
                                    color:
                                        model.questionPoll![index].values.first
                                            ? Colors.green
                                            : Colors.red,
                                  )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return const SizedBox(
                        height: 6,
                      );
                    },
                    itemCount: 4,
                  ),
                ),
              const SizedBox(
                height: 12,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 5.0,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 5.0,
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.favorite_border,
                                size: 16.0,
                                color: Colors.red,
                              ),
                              const SizedBox(
                                width: 5.0,
                              ),
                              Text(
                                cubit.likes[index].toString(),
                                style: Theme.of(context).textTheme.caption,
                              ),
                            ],
                          ),
                        ),
                        onTap: () {
                          cubit.likePosts(cubit.postId[index]);
                        },
                      ),
                    ),
                    Expanded(
                      child: InkWell(
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 5.0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(
                                Icons.chat,
                                size: 16.0,
                                color: Colors.amber,
                              ),
                              SizedBox(
                                width: 5.0,
                              ),
                              // Text(
                              //   HomeCubit.get(context)
                              //       .comment[index]
                              //       .toString(),
                              //   style: Theme.of(context).textTheme.caption,
                              // ),
                            ],
                          ),
                        ),
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  bottom: 10.0,
                ),
                child: Container(
                  width: double.infinity,
                  height: 1.0,
                  color: Colors.grey[300],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 40,
                      child: TextField(
                        onSubmitted: (value) {},
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CommentsScreen(
                                  commentId: cubit.postId[index]),
                            ),
                          );
                        },
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            onPressed: () {
                              print(
                                  'possssssssssssssssssssssssssssssssssssssssssssssssssssst');
                              print(cubit.postId[index]);

                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) {
                                return CommentsScreen(
                                  commentId: cubit.postId[index],
                                );
                              }));
                              cubit.getComment(postId: cubit.postId[index]);
                            },
                            icon: const Icon(
                              Icons.near_me,
                              size: 16,
                            ),
                          ),


                          border: const OutlineInputBorder(),
                          labelText: "Add comment..",
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),

                  InkWell(
                    child: Row(
                      children: [
                        const Icon(
                          Icons.favorite_border,
                          size: 16.0,
                          color: Colors.red,
                        ),
                        const SizedBox(
                          width: 5.0,
                        ),
                        Text(
                          'Like',
                          style: Theme.of(context).textTheme.caption,
                        ),
                      ],
                    ),
                    onTap: () {
                      cubit.likePosts(cubit.postId[index]);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      );

  Widget buildPinPostItem(
    context,
    PostModel model,
    index,
    SocialCubit cubit,
  ) =>
      Card(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        elevation: 5.0,
        margin: const EdgeInsets.symmetric(
          horizontal: 8.0,
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 25.0,
                    backgroundImage: NetworkImage(
                      model.image.toString(),
                    ),
                  ),
                  const SizedBox(
                    width: 15.0,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              model.name.toString(),
                              style: const TextStyle(
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(
                              width: 5.0,
                            ),
                          ],
                        ),
                        Text(
                          model.dateTime.toString().substring(0, 10),
                          style: Theme.of(context).textTheme.caption?.copyWith(
                                height: 1.4,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: 15.0,
                  ),
                  PopupMenuButton<int>(
                    itemBuilder: (context) => [
                      if (model.uId == uId)
                        PopupMenuItem(
                          value: 1,
                          child: InkWell(
                            onTap: () {
                              cubit.removePost(cubit.postId[index]);
                              ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text('Success Remove')));
                            },
                            child: const Row(
                              children: [
                                Text('Remove post'),
                                Spacer(),
                                Icon(Icons.remove)
                              ],
                            ),
                          ),
                        ),
                    ],
                    icon: const Icon(
                      Icons.more_horiz,
                    ),
                    offset: const Offset(0, 20),
                  )
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 15.0,
                ),
                child: Container(
                  width: double.infinity,
                  height: 1.0,
                  color: Colors.grey[300],
                ),
              ),
              if(model.text!.length < 500)
                Text(
                  model.text.toString(),
                  maxLines: 6,
                  style: Theme.of(context).textTheme.subtitle1,
                ),

              if(!cubit.isTextPostShow)
                if(model.text!.length > 500)
                  Text(
                    textDirection: _isRTL(model.text!)
                        ? TextDirection.rtl
                        : TextDirection.ltr,

                    model.text.toString(),
                    maxLines: 6,
                    style: Theme.of(context).textTheme.subtitle1,
                  ),


              if(model.text!.length > 500 )
                IconButton(
                    onPressed: () {
                      cubit.changTextPostShow();
                    },
                    icon:cubit.isTextPostShow ?const Icon(Icons.keyboard_arrow_up_rounded) :const Icon(Icons.keyboard_arrow_down)
                ),
              if(cubit.isTextPostShow)
                Text(
                  model.text.toString(),
                  style: Theme.of(context).textTheme.subtitle1,
                ),
              const SizedBox(
                height: 12,
              ),
              if (model.postImage != '')
                Container(
                  height: 400.0,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: NetworkImage(model.postImage.toString()),
                          fit: BoxFit.cover)),
                ),
              if (model.questionPoll!.length < 0)
                SizedBox(
                  height: model.isClick ? 300 : 210,
                  child: ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () async {
                          await cubit.showAnswerPin(
                            isClick: model.isClick,
                            postId: cubit.postId[index],

                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: model.isClick
                                  ? model.questionPoll![index].values.first
                                      ? Colors.green
                                      : Colors.red
                                  : Colors.grey,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 10,
                                      child: CircleAvatar(
                                        radius: 8,
                                        backgroundColor: Colors.white,
                                        child: CircleAvatar(
                                          radius: 6,
                                          backgroundColor: model.isClick
                                              ? Colors.white
                                              : Colors.blue,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Text(model.questionPoll![index].keys.join())
                                  ],
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                if (model.isClick)
                                  Divider(
                                    thickness: 4,
                                    color:
                                        model.questionPoll![index].values.first
                                            ? Colors.green
                                            : Colors.red,
                                  )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return const SizedBox(
                        height: 6,
                      );
                    },
                    itemCount: 4,
                  ),
                ),
              const SizedBox(
                height: 12,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 5.0,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 5.0,
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.favorite_border,
                                size: 16.0,
                                color: Colors.red,
                              ),
                              const SizedBox(
                                width: 5.0,
                              ),
                              Text(
                                cubit.likes[index].toString(),
                                style: Theme.of(context).textTheme.caption,
                              ),
                            ],
                          ),
                        ),
                        onTap: () {
                          cubit.likePosts(cubit.postId[index]);
                        },
                      ),
                    ),
                    Expanded(
                      child: InkWell(
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 5.0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(
                                Icons.chat,
                                size: 16.0,
                                color: Colors.amber,
                              ),
                              SizedBox(
                                width: 5.0,
                              ),
                              // Text(
                              //   HomeCubit.get(context)
                              //       .comment[index]
                              //       .toString(),
                              //   style: Theme.of(context).textTheme.caption,
                              // ),
                            ],
                          ),
                        ),
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  bottom: 10.0,
                ),
                child: Container(
                  width: double.infinity,
                  height: 1.0,
                  color: Colors.grey[300],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 40,
                      child: TextField(
                        onSubmitted: (value) {},
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CommentsScreen(
                                  commentId: cubit.postId[index]),
                            ),
                          );
                        },
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            onPressed: () {
                              print(
                                  'possssssssssssssssssssssssssssssssssssssssssssssssssssst');
                              print(cubit.postId[index]);

                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) {
                                return CommentsScreen(
                                  commentId: cubit.postId[index],
                                );
                              }));
                              cubit.getComment(postId: cubit.postId[index]);
                            },
                            icon: const Icon(
                              Icons.near_me,
                              size: 16,
                            ),
                          ),
                          // prefixIcon: Padding(
                          //   padding: const EdgeInsets.all(4),
                          //   child: ClipRRect(
                          //     borderRadius:
                          //         BorderRadiusDirectional.circular(100),
                          //     child: Image(
                          //       image: NetworkImage(model.image.toString()),
                          //       fit: BoxFit.contain,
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
                  const SizedBox(
                    width: 10,
                  ),
                  InkWell(
                    child: Row(
                      children: [
                        const Icon(
                          Icons.favorite_border,
                          size: 16.0,
                          color: Colors.red,
                        ),
                        const SizedBox(
                          width: 5.0,
                        ),
                        Text(
                          'Like',
                          style: Theme.of(context).textTheme.caption,
                        ),
                      ],
                    ),
                    onTap: () {
                      cubit.likePosts(cubit.postId[index]);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      );
}
