import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nurseapp/features/chat-feature/cubit/chat-states.dart';

import '../cubit/chat-cubit.dart';
import '../models/chat_model.dart';
import '../models/user_model.dart';

class ChatDetailsAdmin extends StatelessWidget {
  ChatDetailsAdmin({this.model});
  UserDataModel? model;
  var now = DateTime.now();
  TextEditingController textcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChatCubit()
        ..getAllUserData()
        ..GetMessage(reciverid: model!.uId!),
      child: BlocConsumer<ChatCubit, ChatStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = ChatCubit.get(context);
          return Scaffold(
              appBar: AppBar(
                elevation: 0,
                title: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(model!.image),
                      ),
                      const Spacer(),
                      Text(
                        model!.name,
                        style: GoogleFonts.arbutusSlab(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87),
                      ),
                    ],
                  ),
                ),
              ),
              body: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    Expanded(
                      child: ListView.separated(
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            if (cubit.uId == cubit.messages[index].senderId) {
                              print(
                                  'messaggggggggggggggggggggggggggggggggggggggggggge admmmmmin');
                              return Align(
                                alignment: AlignmentDirectional.bottomStart,
                                child: Container(
                                    decoration: const BoxDecoration(
                                        color: Colors.grey,
                                        borderRadius:
                                            BorderRadiusDirectional.only(
                                                bottomStart:
                                                    Radius.circular(10),
                                                topEnd: Radius.circular(10),
                                                topStart: Radius.circular(10))),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                          '${cubit.messages[index].message}'),
                                    )),
                              );
                            } else {
                              print(
                                  'messaggggggggggggggggggggggggggggggggggggggggggge');
                              return Messagesreciver(cubit.messages[index]);
                            }
                          },
                          separatorBuilder: (context, index) => const SizedBox(
                                height: 10,
                              ),
                          itemCount: cubit.messages.length),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            onTap: () {},
                            controller: textcontroller,
                            decoration: InputDecoration(
                                hintText: 'type your message',
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30)),
                                suffixIcon: IconButton(
                                    onPressed: () {
                                      if (textcontroller.text != '') {
                                        cubit.sendMessage(
                                            text: textcontroller.text,
                                            dateTime: now.toString(),
                                            receiverId: model!.uId!);
                                        sendNot(
                                          token: model!.deviceToken,
                                          title: model!.name,
                                          body: textcontroller.text,
                                        );
                                        textcontroller.clear();
                                      }
                                    },
                                    icon: const Icon(
                                      Icons.send,
                                      color: Colors.lightBlueAccent,
                                      size: 30,
                                    ))),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ));
        },
      ),
    );
  }
}

Widget MyMessages(MessageModel model) => Align(
      alignment: AlignmentDirectional.bottomStart,
      child: Container(
          decoration: const BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadiusDirectional.only(
                  bottomStart: Radius.circular(10),
                  topEnd: Radius.circular(10),
                  topStart: Radius.circular(10))),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('${model.message}'),
          )),
    );
Widget Messagesreciver(MessageModel model) => Align(
      alignment: AlignmentDirectional.bottomEnd,
      child: Container(
          decoration: BoxDecoration(
              color: Colors.lightBlueAccent.shade100,
              borderRadius: const BorderRadiusDirectional.only(
                  bottomEnd: Radius.circular(10),
                  topEnd: Radius.circular(10),
                  topStart: Radius.circular(10))),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('${model.message}'),
          )),
    );

Future<void> sendNot({
  required String token,
  required String title,
  required String body,
}) async {
  var headers = {
    'Content-Type': 'application/json',
    'Authorization':
        'key=AAAAOfFL_9s:APA91bG6JWfN-3wQ5Z9keiFO4CX5lhwI2c-8ZkTAyOMN9XtuDpIK-LpC9rcZlco4DZo6VXbAj73sou_d0BkCuhm3W3X8zDYAHg2A1gZ-KZrF7Faa1puic_Qc5IRoRX0NnF4bxxSQlKoT'
  };
  var data = json.encode({
    "to": "!token",
    "notification": {
      "title": "New Massage From $title",
      "body": body,
      "sound": "default"
    },
    "android": {
      "priorite": "HIGH",
      "notification": {
        "notification_priorite": "PRIORITE_MAX",
        "sound": "default",
        "default_sound": "true",
        "default_vibrate_timings": "true",
        "default_ligth_setting": "true"
      }
    },
  });
  var dio = Dio();
  var response = await dio.request(
    'https://fcm.googleapis.com/fcm/send',
    options: Options(
      method: 'POST',
      headers: headers,
    ),
    data: data,
  );

  if (response.statusCode == 200) {
    print(json.encode(response.data));
  } else {
    print(response.statusMessage);
  }
}
