import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart.';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/chat-cubit.dart';
import '../cubit/chat-states.dart';
import '../models/user_model.dart';
import 'chat details_screen.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({Key? key}) : super(key: key);

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChatCubit()..getAllUserData(),
      child: BlocConsumer<ChatCubit, ChatStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            body:(state is GetAllUserSuccessHomePageStates ) ?ListView.separated(
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) =>
                    buildUser(ChatCubit.get(context).allUser[index], context),
                separatorBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 20.0,
                      top: 10,
                    ),
                    child: Container(
                      width: double.infinity,
                      height: 1.0,
                      color: Colors.grey[300],
                    ),
                  );
                },
                itemCount: ChatCubit.get(context).allUser.length) : Center(
              child: CircularProgressIndicator(),
            ),
          );
        },
      ),
    );
  }

  Widget buildUser(UserDataModel model, context) => InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) {
            return ChatDetails(model: model);
          }));
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 35.0,
                backgroundImage: NetworkImage(model.image.toString()),
              ),
              const SizedBox(
                width: 15.0,
              ),
              Text(model.name!),
            ],
          ),
        ),
      );
}
