// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors, prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';

class TasksTile extends StatefulWidget {
  @override
  State<TasksTile> createState() => _TasksTileState();
}

class _TasksTileState extends State<TasksTile> {
  bool isCheaked = false;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        'This is a Task..',
        style: TextStyle(
          decoration: isCheaked ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: TaskCheckBox(
        cheakboxState: isCheaked,
        toggleCheakboxState: (bool? cheakboxState) {
          setState(() {
            isCheaked= cheakboxState!;
          });
        }
      ),
    );
  }
}

class TaskCheckBox extends StatelessWidget {
  final bool cheakboxState;
  final void Function(bool?)? toggleCheakboxState;

  TaskCheckBox({required this.cheakboxState, required this.toggleCheakboxState});

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      activeColor: Colors.lightBlueAccent,
      value: cheakboxState,
      onChanged: toggleCheakboxState,
    );
  }
}
