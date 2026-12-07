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

/// Modal bottom sheet form for entering a new task and saving it to Firestore.
class AddTaskBottomSheet extends StatefulWidget {
  const AddTaskBottomSheet({super.key});

  @override
  State<AddTaskBottomSheet> createState() => _AddTaskBottomSheetState();
}

class _AddTaskBottomSheetState extends State<AddTaskBottomSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submitTask() async {
    if (_formKey.currentState?.validate() != true) return;

    final l10n = context.l10n;
    final authProvider = Provider.of<AppAuthProvider>(context, listen: false);
    final userId = authProvider.firebaseUser?.uid;
    if (userId == null || userId.isEmpty) {
      DialogUtils.showMessage(
        context,
        message: l10n.mustBeLoggedInToAdd,
        posBottomTitle: l10n.ok,
        posBottomAction: () => Navigator.of(context, rootNavigator: true).pop(),
      );
      return;
    }

    final task = Task(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      date: _selectedDate!.dateOnly(),
      time: _selectedTime!.timeOnly(),
      isDone: false,
    );

    DialogUtils.showLoadingDialog(context, message: l10n.addingTaskPleaseWait);

    try {
      await Provider.of<TaskProvider>(
        context,
        listen: false,
      ).addTask(userId, task);

      if (!mounted) return;
      DialogUtils.hideDialog(context);

      DialogUtils.showMessage(
        context,
        message: l10n.taskAddedSuccessfully,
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
        posBottomAction: () => Navigator.of(context, rootNavigator: true).pop(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 24, 20, 20 + bottomInset),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                MaterialTextFormField(
                  label: l10n.taskTitle,
                  controller: _titleController,
                  validator: (val) => AppValidator.validateTaskTitle(
                    val,
                    errorMessage: l10n.enterTaskTitle,
                  ),
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 16),
                MaterialTextFormField(
                  label: l10n.taskDescription,
                  controller: _descriptionController,
                  validator: (val) => AppValidator.validateTaskDescription(
                    val,
                    errorMessage: l10n.enterTaskDescription,
                  ),
                  minLines: 3,
                  maxLines: 4,
                  keyboardType: TextInputType.multiline,
                ),
                const SizedBox(height: 20),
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
                Divider(
                  height: 16,
                  thickness: 1,
                  color: isDark ? Colors.white12 : const Color(0xFFE0E0E0),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _submitTask,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    l10n.addTask,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
