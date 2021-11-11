// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors, prefer_const_constructors_in_immutables, must_be_immutable

import 'package:flutter/material.dart';

class TasksTile extends StatelessWidget {
  bool isCheaked;
  final String taskTile;
  final void Function(bool?)? cheakboxCallback;

  TasksTile({required this.isCheaked,required this.taskTile, required this.cheakboxCallback});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        taskTile,
        style: TextStyle(
          decoration: isCheaked ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: Checkbox(
      activeColor: Colors.lightBlueAccent,
      value: isCheaked,
      onChanged: cheakboxCallback,
      ),
      
    );
  }
}



