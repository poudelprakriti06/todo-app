import 'package:flutter/material.dart';

class Todo {
  final String todo;
  bool done;
  Todo(
  {
    required this.todo,
    this.done = false,
}
      );
}