import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todo_app/database/models/task.dart';

/// Firestore collection helper for managing a user's tasks in `users/{userId}/tasks`.
class TasksCollection {
  CollectionReference<Task> getTasksCollection(String userId) {
    final db = FirebaseFirestore.instance;
    return db
        .collection('users')
        .doc(userId)
        .collection('tasks')
        .withConverter<Task>(
          fromFirestore: (snapshot, options) =>
              Task.fromFireStore(snapshot.data()),
          toFirestore: (task, options) => task.toFireStore(),
        );
  }

  Future<void> createTask(String userId, Task task) {
    final docRef = getTasksCollection(userId).doc();
    task.id = docRef.id;
    return docRef.set(task);
  }

  Future<List<Task>> getAllTasks(String userId, {int? dateInMillis}) async {
    Query<Task> query = getTasksCollection(userId);
    if (dateInMillis != null) {
      query = query.where('date', isEqualTo: dateInMillis);
    }
    query = query.orderBy('time', descending: false);
    final querySnapshot = await query.get();
    return querySnapshot.docs.map((doc) => doc.data()).toList();
  }

  /// Real-time stream of tasks for [userId] on [selectedDate], ordered from oldest to newest time.
  Stream<List<Task>> listenForTasks(String userId, int selectedDate) {
    return getTasksCollection(userId)
        .where('date', isEqualTo: selectedDate)
        .orderBy('time', descending: false)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  Future<void> updateTask(String userId, Task task) {
    final taskId = task.id;
    if (taskId == null || taskId.isEmpty) {
      return Future.error(ArgumentError('Task ID cannot be empty.'));
    }
    return getTasksCollection(userId).doc(taskId).set(task);
  }

  Future<void> toggleTaskDone(String userId, Task task) {
    final taskId = task.id;
    if (taskId == null || taskId.isEmpty) {
      return Future.error(ArgumentError('Task ID cannot be empty.'));
    }
    final nextDone = !(task.isDone ?? false);
    return getTasksCollection(userId).doc(taskId).update({'isDone': nextDone});
  }

  Future<void> removeTask(String userId, Task task) {
    final taskId = task.id;
    if (taskId == null || taskId.isEmpty) {
      return Future.error(ArgumentError('Task ID cannot be empty.'));
    }
    final docRef = getTasksCollection(userId).doc(taskId);
    return docRef.delete();
  }
}
