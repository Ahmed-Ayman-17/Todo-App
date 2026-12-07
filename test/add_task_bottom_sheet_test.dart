import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/database/models/task.dart';
import 'package:todo_app/providers/app_auth_provider.dart';
import 'package:todo_app/providers/settings_provider.dart';
import 'package:todo_app/providers/task_provider.dart';
import 'package:todo_app/ui/home/add_task/add_task_bottom_sheet.dart';
import 'package:todo_app/ui/home/edit_task/edit_task_screen.dart';
import 'package:todo_app/ui/home/home_screen.dart';
import 'package:todo_app/ui/home/list/task_item.dart';
import 'package:todo_app/ui/utils/app_date_utils.dart';
import 'package:todo_app/ui/utils/app_time_utils.dart';

void main() {
  test('Task model serializes to and from Firestore map', () {
    final dateMillis = DateTime(2026, 12, 6, 15, 45).dateOnly();
    final timeMillis = const TimeOfDay(hour: 10, minute: 30).timeOnly();

    final task = Task(
      id: 'task-1',
      title: 'Flutter Task',
      description: 'Connect Firestore',
      date: dateMillis,
      time: timeMillis,
      isDone: false,
    );

    final map = task.toFireStore();
    final parsed = Task.fromFireStore(map);

    expect(parsed.id, 'task-1');
    expect(parsed.title, 'Flutter Task');
    expect(parsed.description, 'Connect Firestore');
    expect(parsed.date, dateMillis);
    expect(parsed.time, timeMillis);
    expect(parsed.isDone, false);
    expect(formatTaskDate(parsed.date), '06/12/2026');
    expect(formatTaskTime(parsed.time), '10:30 AM');
  });

  testWidgets('TaskItem displays time, toggles Done, confirms delete, and opens EditTaskScreen', (
    WidgetTester tester,
  ) async {
    final task = Task(
      id: '1',
      title: 'Play basketball',
      description: 'At the club',
      date: DateTime(2026, 12, 6).dateOnly(),
      time: const TimeOfDay(hour: 10, minute: 30).timeOnly(),
      isDone: false,
    );
    Task? deletedTask;
    Task? doneTask;

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<AppAuthProvider>(
            create: (_) => AppAuthProvider(),
          ),
          ChangeNotifierProvider<TaskProvider>(
            create: (_) => TaskProvider(),
          ),
          ChangeNotifierProvider<SettingsProvider>(
            create: (_) => SettingsProvider(),
          ),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: TaskItem(
              task: task,
              onDeleteClick: (t) => deletedTask = t,
              onDoneTap: (t) => doneTask = t,
            ),
          ),
        ),
      ),
    );

    expect(find.text('Play basketball'), findsOneWidget);
    expect(find.text('10:30 AM'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsOneWidget);

    // Tap check button triggers onDoneTap.
    await tester.tap(find.byIcon(Icons.check));
    await tester.pumpAndSettle();
    expect(doneTask, same(task));

    // Swipe right to reveal delete action and cancel with "No".
    await tester.drag(find.byType(TaskItem), const Offset(300, 0));
    await tester.pumpAndSettle();
    await tester.tap(find.text('delete'));
    await tester.pumpAndSettle();
    expect(
      find.text('Are you sure you want to delete this task?'),
      findsOneWidget,
    );
    await tester.tap(find.text('No'));
    await tester.pumpAndSettle();
    expect(deletedTask, isNull);

    // Swipe again and confirm deletion.
    await tester.drag(find.byType(TaskItem), const Offset(300, 0));
    await tester.pumpAndSettle();
    await tester.tap(find.text('delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(deletedTask, same(task));

    // Tapping TaskItem opens EditTaskScreen with pre-filled values.
    await tester.tap(find.text('Play basketball'));
    await tester.pumpAndSettle();
    expect(find.byType(EditTaskScreen), findsOneWidget);
    expect(find.text('Edit Task'), findsOneWidget);
    expect(find.text('Play basketball'), findsOneWidget);
    expect(find.text('At the club'), findsOneWidget);
    expect(find.text('Save Changes'), findsOneWidget);
  });

  testWidgets(
    'HomeScreen opens AddTaskBottomSheet and validates empty fields',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<AppAuthProvider>(
              create: (_) => AppAuthProvider(),
            ),
            ChangeNotifierProvider<TaskProvider>(
              create: (_) => TaskProvider(),
            ),
            ChangeNotifierProvider<SettingsProvider>(
              create: (_) => SettingsProvider(),
            ),
          ],
          child: MaterialApp(
            theme: ThemeData(useMaterial3: false),
            home: const HomeScreen(),
          ),
        ),
      );

      expect(find.text('Please sign in to view your tasks.'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();
      expect(find.byType(AddTaskBottomSheet), findsOneWidget);

      await tester.tap(find.text('AddTask'));
      await tester.pumpAndSettle();
      expect(find.text('Please enter task title'), findsOneWidget);
      expect(find.text('Please enter task description'), findsOneWidget);
      expect(find.text('Please select a date'), findsOneWidget);
      expect(find.text('Please select a time'), findsOneWidget);
    },
  );
}
