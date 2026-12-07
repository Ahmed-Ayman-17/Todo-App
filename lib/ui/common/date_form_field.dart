import 'package:flutter/material.dart';
import 'package:todo_app/ui/common/picker_form_field.dart';
import 'package:todo_app/ui/utils/app_date_utils.dart';

/// Form field that opens a Material date picker and validates selection.
class DateFormField extends StatelessWidget {
  final String label;
  final String hintText;
  final DateTime? initialDate;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final ValueChanged<DateTime>? onDateChanged;
  final FormFieldValidator<DateTime>? validator;

  const DateFormField({
    super.key,
    this.label = 'Task Date',
    this.hintText = 'select date',
    this.initialDate,
    this.firstDate,
    this.lastDate,
    this.onDateChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return PickerFormField<DateTime>(
      label: label,
      hintText: hintText,
      initialValue: initialDate,
      validator: validator,
      onChanged: onDateChanged,
      onPick: (ctx, currentValue) {
        final effectiveFirst = firstDate ?? today;
        final effectiveLast =
            lastDate ?? DateTime(today.year + 5, today.month, today.day);
        var effectiveInitial = currentValue ?? today;
        if (effectiveInitial.isBefore(effectiveFirst)) {
          effectiveInitial = effectiveFirst;
        } else if (effectiveInitial.isAfter(effectiveLast)) {
          effectiveInitial = effectiveLast;
        }
        return showDatePicker(
          context: ctx,
          initialDate: effectiveInitial,
          firstDate: effectiveFirst,
          lastDate: effectiveLast,
        );
      },
      valueFormatter: (_, value) => formatTaskDate(value.dateOnly()),
    );
  }
}
