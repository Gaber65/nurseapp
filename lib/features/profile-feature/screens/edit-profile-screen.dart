import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nurseapp/features/profile-feature/component/profile-body-component.dart';
import 'package:nurseapp/features/profile-feature/cubit/profile-cubit.dart';
import 'package:nurseapp/features/profile-feature/cubit/profile-state.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit()..getUserData(),
      child: BlocConsumer<ProfileCubit, ProfileStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            body: ProfileBody(),
          );
        },
      ),
    );
  }
}
