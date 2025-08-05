import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'AddTaskPage.dart';
import 'task_model.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Box<Task> taskBox;

  @override
  void initState() {
    super.initState();
    taskBox = Hive.box<Task>('tasks');

    // Debug: Print current tasks in DB
    print('=== CURRENT TASKS IN DB ===');
    print('Total tasks: ${taskBox.length}');
    for (int i = 0; i < taskBox.length; i++) {
      final task = taskBox.getAt(i);
      print('Task $i: ${task?.title} - ${task?.description} - Completed: ${task?.completed}');
    }
    print('=========================');
  }

  void addTask(Task task) {
    taskBox.add(task);
    print('✅ ADDED TASK: ${task.title} - Total tasks now: ${taskBox.length}');
    setState(() {});
  }

  void deleteTask(int index) {
    final task = taskBox.getAt(index);
    taskBox.deleteAt(index);
    print('❌ DELETED TASK: ${task?.title} - Total tasks now: ${taskBox.length}');
    setState(() {});
  }

  void toggleTaskCompletion(int index) {
    final task = taskBox.getAt(index);
    if (task != null) {
      task.completed = !task.completed;
      task.save(); // Save changes to Hive
      print('🔄 TOGGLED TASK: ${task.title} - Completed: ${task.completed}');
      setState(() {});
    }
  }

  // Debug method to print all tasks
  void printAllTasks() {
    print('=== ALL TASKS DEBUG ===');
    print('Total tasks: ${taskBox.length}');
    for (int i = 0; i < taskBox.length; i++) {
      final task = taskBox.getAt(i);
      print('Task $i: ${task?.title} - ${task?.description} - Completed: ${task?.completed}');
    }
    print('=====================');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Your List of Tasks',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        actions: [
          // Debug button to print all tasks
          IconButton(
            icon: Icon(Icons.bug_report),
            onPressed: printAllTasks,
            tooltip: 'Debug: Print all tasks',
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: taskBox.listenable(),
        builder: (context, Box<Task> box, _) {
          if (box.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.task_alt,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No tasks yet!',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Add a task to get started',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[500],
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'DB has ${box.length} tasks',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              // Debug info at the top
              Container(
                padding: EdgeInsets.all(8),
                color: Colors.yellow[100],
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'DB Status: ${box.length} tasks stored',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.storage, size: 16),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: box.length,
                  itemBuilder: (context, index) {
                    final task = box.getAt(index);
                    if (task == null) return SizedBox.shrink();

                    return Dismissible(
                      key: Key(task.title + index.toString()),
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: EdgeInsets.only(right: 20.0),
                        child: Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (direction) {
                        final deletedTask = task.title;
                        deleteTask(index);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Task "$deletedTask" deleted from DB'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      child: CheckboxListTile(
                        title: Text(
                          task.title,
                          style: TextStyle(
                            decoration: task.completed
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (task.description.isNotEmpty)
                              Text(
                                task.description,
                                style: TextStyle(
                                  decoration: task.completed
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                ),
                              ),
                            // Debug info for each task
                            Text(
                              'DB Index: $index | Completed: ${task.completed}',
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey[600],
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                        value: task.completed,
                        onChanged: (bool? value) {
                          toggleTaskCompletion(index);
                        },
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return Divider(color: Colors.blue, thickness: 1);
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newTask = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddTaskPage()),
          );

          if (newTask != null) {
            addTask(newTask);
          }
        },
        tooltip: 'Add Task',
        child: Icon(Icons.add),
      ),
    );
  }
}