// ignore_for_file: prefer_const_declarations, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:to_do_app_v2/widgets/add_task.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

final Color icon_color = const Color(0xff6B3F69);

class _HomeScreenState extends State<HomeScreen> {
  int currnet_index = 0;

  void ontap(int index) {
    setState(() {
      currnet_index = index;
    });
  }

  // List<Widget> pages=[
  //   HomeScreen(),
  //   SearchBar(),
  //   AddTaskButton(onTaskAdded: (String ) {  },),
  //   Settings(),
  //   Profile(),

  // ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        height: 70,
        selectedIndex: currnet_index,
        onDestinationSelected: ontap,
        backgroundColor: Color.fromARGB(199, 221, 195, 195),
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.note_alt_outlined, color: icon_color),
            selectedIcon: Icon(Icons.note_alt_outlined, color: icon_color),
            label: 'Tasks',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_rounded, color: icon_color),
            selectedIcon: Icon(Icons.calendar_month_rounded, color: icon_color),
            label: 'Calender',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outlined, color: icon_color),
            selectedIcon: Icon(
              Icons.person_outlined,
              color: icon_color,
            ),
            label: 'Mine',
          ),
        ],
      ),
      backgroundColor: Colors.white,
      appBar: AppBar(
        actionsIconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xff6B3F69),
        title: const Text(
          'TO_DO List ',
          style: TextStyle(
              color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(), // Placeholder for your main content
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (context) {
              return Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom),
                child: Container(
                  height: 180,
                  width: double.infinity,
                  child: const ModalSheet(),
                ),
              );
            },
          );
        },
        backgroundColor: icon_color,
        shape: const CircleBorder(),
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 30,
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
