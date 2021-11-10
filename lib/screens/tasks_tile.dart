// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors

import 'package:flutter/material.dart';

class TasksTile extends StatelessWidget {
  
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text('This is a Task..'),
      trailing: Checkbox(
        onChanged: null,
        value: false,
      ),
    );
  }
}