import 'package:flutter/material.dart';

/// Shared FormField layout for picker-based inputs such as date and time.
class PickerFormField<T> extends FormField<T> {
  PickerFormField({
    super.key,
    required String label,
    required String hintText,
    required Future<T?> Function(BuildContext context, T? currentValue) onPick,
    required String Function(BuildContext context, T value) valueFormatter,
    ValueChanged<T>? onChanged,
    super.initialValue,
    super.validator,
    super.autovalidateMode,
  }) : super(
         builder: (FormFieldState<T> state) {
           final context = state.context;
           final primaryColor = Theme.of(context).primaryColor;
           final isDark = Theme.of(context).brightness == Brightness.dark;
           final hasValue = state.value != null;
           final displayText = hasValue
               ? valueFormatter(context, state.value as T)
               : hintText;

           final valueColor = isDark ? Colors.white : Colors.black87;
           final hintColor = isDark ? Colors.white60 : Colors.black54;

           return Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             mainAxisSize: MainAxisSize.min,
             children: [
               Text(
                 label,
                 style: TextStyle(
                   color: primaryColor,
                   fontSize: 16,
                   fontWeight: FontWeight.w500,
                 ),
               ),
               const SizedBox(height: 12),
               InkWell(
                 borderRadius: BorderRadius.circular(6),
                 onTap: () async {
                   final picked = await onPick(context, state.value);
                   if (picked != null) {
                     state.didChange(picked);
                     onChanged?.call(picked);
                   }
                 },
                 child: Padding(
                   padding: const EdgeInsets.symmetric(vertical: 8),
                   child: SizedBox(
                     width: double.infinity,
                     child: Text(
                       displayText,
                       style: TextStyle(
                         color: hasValue ? valueColor : hintColor,
                         fontSize: 16,
                         fontWeight: hasValue
                             ? FontWeight.w500
                             : FontWeight.w400,
                       ),
                     ),
                   ),
                 ),
               ),
               if (state.hasError) ...[
                 const SizedBox(height: 4),
                 Text(
                   state.errorText!,
                   style: TextStyle(
                     color: Theme.of(context).colorScheme.error,
                     fontSize: 12,
                   ),
                 ),
               ],
             ],
           );
         },
       );
}
