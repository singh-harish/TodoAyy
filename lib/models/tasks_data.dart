import 'package:flutter/foundation.dart';
import 'tasks.dart';

class TasksData extends ChangeNotifier {
  
  List<Task> tasks = [
    Task(name: 'Buy Eggs'),
    Task(name: 'Buy Bread'),
    Task(name: 'Buy Mayo'),
    Task(name: 'Buy Butter'),
  ];

  int get taskCount {
    return tasks.length;
  }

}