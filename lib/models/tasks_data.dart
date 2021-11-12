import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'tasks.dart';

class TasksData extends ChangeNotifier {
  
  final List<Task> _tasks = [
    Task(name: 'Buy Eggs'),
    Task(name: 'Buy Bread'),
    Task(name: 'Buy Mayo'),
    Task(name: 'Buy Butter'),
  ];

  UnmodifiableListView<Task> get tasks {
    return UnmodifiableListView(_tasks);
  }

  int get taskCount {
    return _tasks.length;
  }

  void addData(String newTaskTitle){
    final task= Task(name: newTaskTitle);
    _tasks.add(task);
    notifyListeners();
  }

}