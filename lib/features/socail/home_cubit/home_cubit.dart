import 'package:bloc/bloc.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

import '../../../my_theme.dart';






part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  static HomeCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;
  List<BottomNavigationBarItem> navItems = [
    BottomNavigationBarItem(
      icon: const Icon(Icons.home_outlined),
      label: 'Home',
      activeIcon: Icon(
        Icons.home,
        color: MyTheme.mainColr,
      ),
    ),
    BottomNavigationBarItem(
      icon: const Icon(Icons.category_outlined),
      label: 'Category',
      activeIcon: Icon(
        Icons.category,
        color: MyTheme.mainColr,
      ),
    ),
  ];

  void changeNavIndex(index) {
    currentIndex = index;
    emit(ChangeHomeNavIndexState());
  }

  // List<Widget> screens = [
  //   HomeCat(),
  //   CalculatorsScreen(),
  // ];

}
