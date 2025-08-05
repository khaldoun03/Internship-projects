import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
// import 'package:to_do_list_internship/AddTaskPage.dart';
import 'login.dart';
import 'homePage.dart';
import 'AddTaskPage.dart';
import 'task_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register the Task adapter
  Hive.registerAdapter(TaskAdapter());

  // Open the tasks box
  await Hive.openBox<Task>('tasks');

  runApp(MaterialApp(
    title: 'To Do List Application',
    theme: ThemeData(primaryColor: Colors.orange[600]),
    initialRoute: '/',
    routes: {
      '/': (context) => Login(),
      '/HomePage': (context) => HomePage(),
      '/login': (context) => Login(),
      '/AddNewTask': (context) => AddTaskPage()
    },
  ));
}