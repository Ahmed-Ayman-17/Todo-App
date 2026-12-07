import 'package:flutter/material.dart';
import 'package:todo_app/ui/common/picker_form_field.dart';

/// Form field that opens a Material time picker and validates selection.
class TimeFormField extends StatelessWidget {
  final String label;
  final String hintText;
  final TimeOfDay? initialTime;
  final ValueChanged<TimeOfDay>? onTimeChanged;
  final FormFieldValidator<TimeOfDay>? validator;

  const TimeFormField({
    super.key,
    this.label = 'Task Time',
    this.hintText = 'select time',
    this.initialTime,
    this.onTimeChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return PickerFormField<TimeOfDay>(
      label: label,
      hintText: hintText,
      initialValue: initialTime,
      validator: validator,
      onChanged: onTimeChanged,
      onPick: (ctx, currentValue) {
        return showTimePicker(
          context: ctx,
          initialTime: currentValue ?? TimeOfDay.now(),
        );
      },
      valueFormatter: (ctx, value) => value.format(ctx),
    );
  }
}
