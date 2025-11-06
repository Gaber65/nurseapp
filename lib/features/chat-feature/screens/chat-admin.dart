import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart.';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nurseapp/features/chat-feature/screens/chat-details-admin.dart';

import '../cubit/chat-cubit.dart';
import '../cubit/chat-states.dart';
import '../models/user_model.dart';
import 'chat details_screen.dart';

class AdminChatScreen extends StatelessWidget {
  const AdminChatScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChatCubit()..getAdminData(),
      child: BlocConsumer<ChatCubit, ChatStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit =ChatCubit.get(context);
          return Scaffold(
            body: (state is GetAllUserSuccessHomePageStates) ? InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return ChatDetailsAdmin(
                        model: cubit.alladmin.first,
                      );
                    },
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 35.0,
                      backgroundImage: NetworkImage(cubit.alladmin.first.image.toString()),
                    ),
                    const SizedBox(
                      width: 15.0,
                    ),
                    Text(cubit.alladmin.first.name),
                  ],
                ),
              ),
            ) :const Column(),
          );
        },
      ),
    );
  }
}
