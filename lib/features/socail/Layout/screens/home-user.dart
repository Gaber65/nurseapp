import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/social_cubit.dart';




class HomeUser extends StatelessWidget {
  const HomeUser({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SocialCubit()..getUserData()..getPosts(),
      child: BlocConsumer<SocialCubit, SocialState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        builder: (context, state) {
          var cubit = SocialCubit.get(context);
          return Scaffold(
            appBar: AppBar(
              elevation: 0,
              title: Text(
                cubit.titleuser[cubit.currentIndex],
              ),
              foregroundColor: Colors.white,
            ),
            body: cubit.screensuser[cubit.currentIndex],
            bottomNavigationBar: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              elevation: 0,
              currentIndex: cubit.currentIndex,
              items: cubit.navItemsuser,
              onTap: (index) {
                cubit.changeNavIndex(index);
              },
            ),
          );
        },
      ),
    );
  }
}
