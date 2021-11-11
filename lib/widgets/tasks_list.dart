// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:todoayy/models/tasks.dart';
import 'package:todoayy/screens/tasks_tile.dart';

class TasksList extends StatefulWidget {

  final List<Task> tasks;

  TasksList({required this.tasks});
  @override
  State<TasksList> createState() => _TasksListState();
}

class _TasksListState extends State<TasksList> {
  
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.tasks.length,
      itemBuilder: (context, index) {
        return TasksTile(
          taskTile: widget.tasks[index].name,
          isCheaked: widget.tasks[index].isDone,
          cheakboxCallback: (cheakboxState) {
            setState(() {
              widget.tasks[index].toggleDone();
            });
          },
        );
      },
    );
  }
}
