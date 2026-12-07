/// Firestore data model for a task document inside `users/{userId}/tasks`.
class Task {
  String? id;
  String? title;
  String? description;
  int? date;
  int? time;
  bool? isDone;

  Task({
    this.id,
    this.title,
    this.description,
    this.date,
    this.time,
    this.isDone = false,
  });

  Task.fromFireStore(Map<String, dynamic>? data)
    : this(
        id: data?['id'] as String?,
        title: data?['title'] as String?,
        description: data?['description'] as String?,
        date: data?['date'] as int?,
        time: data?['time'] as int?,
        isDone: data?['isDone'] as bool?,
      );

  Map<String, dynamic> toFireStore() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date,
      'time': time,
      'isDone': isDone ?? false,
    };
  }
}
