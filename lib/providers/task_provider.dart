import 'package:flutter/material.dart';
import 'package:todo_app/database/collections/tasks_collection.dart';
import 'package:todo_app/database/models/task.dart';

/// State manager coordinating Firestore task CRUD operations and streams.
class TaskProvider extends ChangeNotifier {
  final TasksCollection tasksCollection = TasksCollection();

  Future<List<Task>> getAllTasks(String userId, {int? dateInMillis}) {
    return tasksCollection.getAllTasks(userId, dateInMillis: dateInMillis);
  }

  Stream<List<Task>> listenForTasks(String userId, int selectedDate) {
    return tasksCollection.listenForTasks(userId, selectedDate);
  }

  Future<void> addTask(String userId, Task task) async {
    await tasksCollection.createTask(userId, task);
    notifyListeners();
  }

  Future<void> updateTask(String userId, Task task) async {
    await tasksCollection.updateTask(userId, task);
    notifyListeners();
  }

  Future<void> toggleTaskDone(String userId, Task task) async {
    await tasksCollection.toggleTaskDone(userId, task);
    notifyListeners();
  }

  Future<void> removeTask(String userId, Task task) async {
    await tasksCollection.removeTask(userId, task);
    notifyListeners();
  }
}
