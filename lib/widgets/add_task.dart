// AddTaskButton widget

import 'package:flutter/material.dart';

class ModalSheet extends StatefulWidget {
  const ModalSheet({super.key});

  @override
  State<ModalSheet> createState() => _ModalSheetState();
}

class _ModalSheetState extends State<ModalSheet> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 19, horizontal: 8),
          child: TextField(
            decoration: InputDecoration(
              fillColor: Colors.grey,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.purple)),
              labelText: 'New Task',
              hintText: 'Enter your task',
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Color.fromARGB(68, 158, 158, 158),
                  borderRadius: BorderRadius.circular(35),
                ),
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    'No Category',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ),
              ),
              IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.calendar_month_outlined,
                    color: Color(0xff8D5F8C),
                  )),
              IconButton(
                  style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.all(const Color(0xffA376A2))),
                  onPressed: () {},
                  icon: const Icon(
                    Icons.arrow_upward_sharp,
                    color: Colors.white,
                  ))
            ],
          ),
        )
      ],
    );
  }
}
