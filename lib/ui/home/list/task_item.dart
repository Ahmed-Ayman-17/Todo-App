import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:todo_app/database/models/task.dart';
import 'package:todo_app/l10n/app_localizations.dart';
import 'package:todo_app/ui/home/edit_task/edit_task_screen.dart';
import 'package:todo_app/ui/utils/app_theme.dart';
import 'package:todo_app/ui/utils/app_time_utils.dart';
import 'package:todo_app/ui/utils/dialog_utils.dart';

class TaskItem extends StatelessWidget {
  final Task task;
  final void Function(Task task)? onDeleteClick;
  final void Function(Task task)? onDoneTap;

  const TaskItem({
    super.key,
    required this.task,
    this.onDeleteClick,
    this.onDoneTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final primaryColor = Theme.of(context).primaryColor;
    const successColor = AppTheme.successGreen;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isDone = task.isDone ?? false;
    final formattedTime = formatTaskTime(task.time);
    final secondaryTextColor = isDark ? Colors.white70 : Colors.black87;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Slidable(
        startActionPane: ActionPane(
          motion: const DrawerMotion(),
          extentRatio: 0.25,
          children: [
            SlidableAction(
              onPressed: (_) {
                DialogUtils.showMessage(
                  context,
                  message: l10n.deleteTaskConfirmation,
                  posBottomTitle: l10n.confirm,
                  posBottomAction: () {
                    Navigator.of(context, rootNavigator: true).pop();
                    onDeleteClick?.call(task);
                  },
                  negBottomTitle: l10n.no,
                );
              },
              backgroundColor: AppTheme.dangerRed,
              foregroundColor: Colors.white,
              icon: Icons.delete,
              label: l10n.delete,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                bottomLeft: Radius.circular(15),
              ),
            ),
          ],
        ),
        child: Material(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(15),
          elevation: isDark ? 0 : 1,
          shadowColor: const Color.fromRGBO(0, 0, 0, 0.08),
          child: InkWell(
            borderRadius: BorderRadius.circular(15),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => EditTaskScreen(task: task),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
              child: Row(
                children: [
                  // Animated vertical bar indicator
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: 4,
                    height: 62,
                    decoration: BoxDecoration(
                      color: isDone ? successColor : primaryColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(width: 18),

                  // Title and Time column
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 250),
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isDone ? successColor : primaryColor,
                          ),
                          child: Text(
                            task.title ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(
                              Icons.access_time_outlined,
                              size: 16,
                              color: secondaryTextColor,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              formattedTime,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: secondaryTextColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Animated Done status or Check button
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    transitionBuilder: (child, animation) =>
                        ScaleTransition(scale: animation, child: child),
                    child: isDone
                        ? InkWell(
                            key: const ValueKey('done-badge'),
                            onTap: onDoneTap == null
                                ? null
                                : () => onDoneTap!(task),
                            borderRadius: BorderRadius.circular(8),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 4,
                              ),
                              child: Text(
                                l10n.done,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: successColor,
                                ),
                              ),
                            ),
                          )
                        : InkWell(
                            key: const ValueKey('check-btn'),
                            onTap: onDoneTap == null
                                ? null
                                : () => onDoneTap!(task),
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: primaryColor,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
