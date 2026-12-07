import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/database/models/task.dart';
import 'package:todo_app/l10n/app_localizations.dart';
import 'package:todo_app/providers/app_auth_provider.dart';
import 'package:todo_app/providers/task_provider.dart';
import 'package:todo_app/ui/common/date_form_field.dart';
import 'package:todo_app/ui/common/material_text_form_field.dart';
import 'package:todo_app/ui/common/time_form_field.dart';
import 'package:todo_app/ui/utils/app_date_utils.dart';
import 'package:todo_app/ui/utils/app_theme.dart';
import 'package:todo_app/ui/utils/app_time_utils.dart';
import 'package:todo_app/ui/utils/dialog_utils.dart';
import 'package:todo_app/ui/utils/validation_utils.dart';

/// Screen for editing an existing task's title, description, date, and time.
class EditTaskScreen extends StatefulWidget {
  final Task task;

  const EditTaskScreen({super.key, required this.task});

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.title ?? '');
    _descriptionController = TextEditingController(
      text: widget.task.description ?? '',
    );

    if (widget.task.date != null) {
      _selectedDate = DateTime.fromMillisecondsSinceEpoch(widget.task.date!);
    }
    if (widget.task.time != null) {
      _selectedTime = TimeOfDay.fromDateTime(
        DateTime.fromMillisecondsSinceEpoch(widget.task.time!),
      );
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    if (_formKey.currentState?.validate() != true) return;

    final l10n = context.l10n;
    final authProvider = Provider.of<AppAuthProvider>(context, listen: false);
    final userId = authProvider.firebaseUser?.uid;

    if (userId == null || userId.isEmpty) {
      DialogUtils.showMessage(
        context,
        message: l10n.mustBeLoggedInToUpdate,
        posBottomTitle: l10n.ok,
      );
      return;
    }

    final updatedTask = Task(
      id: widget.task.id,
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      date: _selectedDate!.dateOnly(),
      time: _selectedTime!.timeOnly(),
      isDone: widget.task.isDone ?? false,
    );

    DialogUtils.showLoadingDialog(
      context,
      message: l10n.savingChangesPleaseWait,
    );

    try {
      await Provider.of<TaskProvider>(
        context,
        listen: false,
      ).updateTask(userId, updatedTask);

      if (!mounted) return;
      DialogUtils.hideDialog(context);

      DialogUtils.showMessage(
        context,
        message: l10n.taskUpdatedSuccessfully,
        posBottomTitle: l10n.ok,
        posBottomAction: () {
          Navigator.of(context, rootNavigator: true).pop();
          Navigator.of(context).pop(true);
        },
      );
    } catch (e) {
      if (!mounted) return;
      DialogUtils.hideDialog(context);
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.toDoList)),
      body: Stack(
        children: [
          Container(
            color: AppTheme.primaryBlue,
            height: 75,
            width: double.infinity,
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 320),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, 20 * (1 - value)),
                    child: child,
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 28,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.editTask,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 24),
                      MaterialTextFormField(
                        label: l10n.taskTitle,
                        controller: _titleController,
                        validator: (val) => AppValidator.validateTaskTitle(
                          val,
                          errorMessage: l10n.enterTaskTitle,
                        ),
                        textInputAction: TextInputAction.next,
                      ),
                      const SizedBox(height: 18),
                      MaterialTextFormField(
                        label: l10n.taskDetails,
                        controller: _descriptionController,
                        validator: (val) =>
                            AppValidator.validateTaskDescription(
                              val,
                              errorMessage: l10n.enterTaskDescription,
                            ),
                        minLines: 3,
                        maxLines: 4,
                        keyboardType: TextInputType.multiline,
                      ),
                      const SizedBox(height: 24),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: DateFormField(
                              label: l10n.taskDate,
                              hintText: l10n.selectDate,
                              initialDate: _selectedDate,
                              validator: (val) => AppValidator.validateTaskDate(
                                val,
                                errorMessage: l10n.selectTaskDate,
                              ),
                              onDateChanged: (date) => _selectedDate = date,
                            ),
                          ),
                          const SizedBox(width: 24),
                          Expanded(
                            child: TimeFormField(
                              label: l10n.taskTime,
                              hintText: l10n.selectTime,
                              initialTime: _selectedTime,
                              validator: (val) => AppValidator.validateTaskTime(
                                val,
                                errorMessage: l10n.selectTaskTime,
                              ),
                              onTimeChanged: (time) => _selectedTime = time,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 36),
                      ElevatedButton(
                        onPressed: _saveChanges,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryBlue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          l10n.saveChanges,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
