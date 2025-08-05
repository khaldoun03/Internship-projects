import 'package:hive/hive.dart';

part 'task_model.g.dart';

@HiveType(typeId: 0)
class Task extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String description;

  @HiveField(2)
  bool completed;

  Task({
    required this.title,
    required this.description,
    this.completed = false,
  });

  @override
  String toString() {
    return 'Task{title: $title, description: $description, completed: $completed}';
  }
}