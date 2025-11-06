import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../my_theme.dart';
import '../../model/post_model.dart';
import '../cubit/social_cubit.dart';
import '../socail_home_page.dart';

class PollScreen extends StatefulWidget {
  @override
  _PollScreenState createState() => _PollScreenState();
}

class _PollScreenState extends State<PollScreen> {
  var questionController = TextEditingController();

  var questionTextController1 = TextEditingController();
  var questionTextController2 = TextEditingController();
  var questionTextController3 = TextEditingController();
  var questionTextController4 = TextEditingController();

  bool state0 = false;
  bool state1 = false;
  bool state2 = false;
  bool state3 = false;

  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    List<Map<String, bool>> pollList = [
      {questionTextController1.text: state0},
      {questionTextController2.text: state1},
      {questionTextController3.text: state2},
      {questionTextController4.text: state3},
    ];

    return BlocProvider(
      create: (context) => SocialCubit()..getUserData(),
      child: BlocConsumer<SocialCubit, SocialState>(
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
            resizeToAvoidBottomInset: false,
            appBar: AppBar(
              title: const Text('Create Poll'),
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              elevation: 0,
            ),
            body: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  TextFormField(
                    validator: (value) {
                      return 'Add question';
                    },
                    controller: questionController,
                    decoration: const InputDecoration(
                      hintText: 'What is your Question ?',
                    ),
                  ),
                  const SizedBox(height: 25),
                  TextFormField(
                    validator: (value) {
                      return 'Add question';
                    },
                    controller: questionTextController1,
                    decoration: InputDecoration(
                      hintText: 'Answer One',
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            state0 = !state0;
                            print(state);
                          });
                        },
                        icon: CircleAvatar(
                          backgroundColor: state0 ? Colors.green : Colors.red,
                          child: Icon(
                            Icons.done,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    validator: (value) {
                      return 'Add question';
                    },
                    controller: questionTextController2,
                    decoration: InputDecoration(
                      hintText: 'Answer Two',
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            state1 = !state1;
                            print(state);
                          });
                        },
                        icon: CircleAvatar(
                          backgroundColor: state1 ? Colors.green : Colors.red,
                          child: Icon(
                            Icons.done,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: questionTextController3,
                    validator: (value) {
                      return 'Add question';
                    },
                    decoration: InputDecoration(
                      hintText: 'Answer Three',
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            state2 = !state2;
                            print(state);
                          });
                        },
                        icon: CircleAvatar(
                          backgroundColor: state2 ? Colors.green : Colors.red,
                          child: Icon(
                            Icons.done,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: questionTextController4,
                    validator: (value) {
                      return 'Add question';
                    },
                    decoration: InputDecoration(
                      hintText: 'Answer Four',
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            state3 = !state3;
                            print(state);
                          });
                        },
                        icon: CircleAvatar(
                          backgroundColor: state3 ? Colors.green : Colors.red,
                          child: Icon(
                            Icons.done,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  MaterialButton(
                    onPressed: () {
                      cubit
                          .createPostPoll(
                        title: questionController.text,
                        list: pollList,
                        dateTime: DateTime.now().toString(),
                      )
                          .then((value) {
                        if (state is CreatePostSuccessStates) {
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context) {
                              return SocialHomePage();
                            },
                          ));
                        }
                      });
                    },
                    color: MyTheme.mainColr,
                    minWidth: double.infinity,
                    child: Text(
                      'Submit',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
