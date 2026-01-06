import 'package:flutter/material.dart';
import 'package:my_project_two/ui/screens/progress_task_screen.dart';

import 'new_task_screen.dart';
class MainNavBarHolderScreens extends StatefulWidget {
  const MainNavBarHolderScreens({super.key});

  @override
  State<MainNavBarHolderScreens> createState() => _MainNavBarHolderScreensState();
}

class _MainNavBarHolderScreensState extends State<MainNavBarHolderScreens> {
  int _selectedIndex =0;

List <Widget> _screens =[
  NewTaskScreen(),
  ProgressTaskScreen(),
  ProgressTaskScreen(),
  ProgressTaskScreen(),
];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
           selectedIndex:_selectedIndex  ,
          onDestinationSelected: (int index) {
            _selectedIndex = index;
            setState(() {

            });
          },
          destinations: [
            NavigationDestination(
                icon: Icon(Icons.dehaze_outlined), label: 'New Task'),
            NavigationDestination(
                icon: Icon(Icons.done_all), label: 'Compelted'),
            NavigationDestination(icon: Icon(Icons.clear), label: 'Canceled'),
            NavigationDestination(icon: Icon(Icons.refresh), label: 'Progress'),
          ]),

    );
  }
}
