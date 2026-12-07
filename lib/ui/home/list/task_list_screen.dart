import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/database/models/task.dart';
import 'package:todo_app/l10n/app_localizations.dart';
import 'package:todo_app/providers/app_auth_provider.dart';
import 'package:todo_app/providers/settings_provider.dart';
import 'package:todo_app/providers/task_provider.dart';
import 'package:todo_app/ui/home/list/task_item.dart';
import 'package:todo_app/ui/utils/app_date_utils.dart';
import 'package:todo_app/ui/utils/app_theme.dart';
import 'package:todo_app/ui/utils/dialog_utils.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  DateTime selectedDate = DateTime.now();

  Future<void> deleteTask(Task task) async {
    final l10n = context.l10n;
    final authProvider = Provider.of<AppAuthProvider>(context, listen: false);
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);
    final userId = authProvider.firebaseUser?.uid;

    if (userId == null || userId.isEmpty) {
      DialogUtils.showMessage(
        context,
        message: l10n.mustBeLoggedInToDelete,
        posBottomTitle: l10n.ok,
      );
      return;
    }

    DialogUtils.showLoadingDialog(context, message: l10n.pleaseWait);

    try {
      await taskProvider.removeTask(userId, task);

      if (!mounted) return;
      DialogUtils.hideDialog(context);
    } catch (e) {
      if (!mounted) return;
      DialogUtils.hideDialog(context);

      DialogUtils.showMessage(
        context,
        message: '${l10n.somethingWentWrong}: $e',
        posBottomTitle: l10n.retry,
        posBottomAction: () {
          Navigator.of(context, rootNavigator: true).pop();
          deleteTask(task);
        },
        negBottomTitle: l10n.cancel,
      );
    }
  }

  Future<void> toggleTaskDone(Task task) async {
    final l10n = context.l10n;
    final authProvider = Provider.of<AppAuthProvider>(context, listen: false);
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);
    final userId = authProvider.firebaseUser?.uid;

    if (userId == null || userId.isEmpty) {
      DialogUtils.showMessage(
        context,
        message: l10n.mustBeLoggedInToUpdate,
        posBottomTitle: l10n.ok,
      );
      return;
    }

    try {
      await taskProvider.toggleTaskDone(userId, task);
    } catch (e) {
      if (!mounted) return;
      DialogUtils.showMessage(
        context,
        message: '${l10n.somethingWentWrong}: $e',
        posBottomTitle: l10n.ok,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final authProvider = Provider.of<AppAuthProvider>(context);
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);
    final settingsProvider = Provider.of<SettingsProvider>(context);
    final userId = authProvider.firebaseUser?.uid;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dayCardColor = isDark ? AppTheme.darkSurface : Colors.white;
    final inactiveTextColor = isDark ? Colors.white : Colors.black87;

    return Column(
      children: [
        // Blue Header background overlapping Calendar Timeline
        Stack(
          children: [
            Container(
              color: AppTheme.primaryBlue,
              height: 50,
              width: double.infinity,
            ),
            EasyDateTimeLine(
              initialDate: selectedDate,
              locale: settingsProvider.locale.languageCode,
              onDateChange: (newDate) {
                setState(() {
                  selectedDate = newDate;
                });
              },
              headerProps: const EasyHeaderProps(showHeader: false),
              dayProps: EasyDayProps(
                dayStructure: DayStructure.dayStrDayNum,
                height: 80,
                width: 60,
                activeDayStyle: DayStyle(
                  decoration: BoxDecoration(
                    color: dayCardColor,
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    boxShadow: [
                      BoxShadow(
                        color: Color.fromRGBO(0, 0, 0, isDark ? 0.25 : 0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  dayStrStyle: const TextStyle(
                    color: AppTheme.primaryBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  dayNumStyle: const TextStyle(
                    color: AppTheme.primaryBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                inactiveDayStyle: DayStyle(
                  decoration: BoxDecoration(
                    color: dayCardColor,
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                  ),
                  dayStrStyle: TextStyle(
                    color: inactiveTextColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  dayNumStyle: TextStyle(
                    color: inactiveTextColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                todayStyle: DayStyle(
                  decoration: BoxDecoration(
                    color: dayCardColor,
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                  ),
                  dayStrStyle: TextStyle(
                    color: inactiveTextColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  dayNumStyle: TextStyle(
                    color: inactiveTextColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 15),

        // Real-time stream of tasks ordered by time (oldest -> newest)
        Expanded(
          child: userId == null || userId.isEmpty
              ? Center(
                  child: Text(
                    l10n.pleaseSignInToViewTasks,
                    style: TextStyle(
                      fontSize: 16,
                      color: isDark ? Colors.white60 : Colors.black54,
                    ),
                  ),
                )
              : StreamBuilder<List<Task>>(
                  stream: taskProvider.listenForTasks(
                    userId,
                    selectedDate.dateOnly(),
                  ),
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.error_outline,
                                size: 48,
                                color: Colors.redAccent,
                              ),
                              const SizedBox(height: 12),
                              SelectableText(
                                '${l10n.somethingWentWrong}:\n${snapshot.error}',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: isDark ? Colors.white : Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 12),
                              ElevatedButton(
                                onPressed: () => setState(() {}),
                                child: Text(l10n.retry),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    if (snapshot.connectionState == ConnectionState.waiting &&
                        !snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final tasks = snapshot.data ?? [];
                    if (tasks.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.task_alt_outlined,
                              size: 56,
                              color: isDark ? Colors.white30 : Colors.black38,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              l10n.noTasksForThisDay,
                              style: TextStyle(
                                fontSize: 16,
                                color: isDark ? Colors.white60 : Colors.black54,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.only(bottom: 90),
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        final task = tasks[index];
                        return TaskItem(
                          key: ValueKey(task.id ?? index),
                          task: task,
                          onDeleteClick: deleteTask,
                          onDoneTap: toggleTaskDone,
                        );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}
