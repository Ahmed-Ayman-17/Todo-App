import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/l10n/app_localizations.dart';
import 'package:todo_app/providers/settings_provider.dart';
import 'package:todo_app/ui/utils/app_theme.dart';

/// Settings tab allowing the user to switch Language (EN/AR) and Theme Mode (Light/Dark).
class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settingsProvider = Provider.of<SettingsProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final labelColor = isDark ? Colors.white : Colors.black87;
    final fieldFillColor = isDark ? AppTheme.darkSurface : Colors.white;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Matching blue header band below the AppBar as in the design
        Container(
          color: AppTheme.primaryBlue,
          height: 50,
          width: double.infinity,
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(28, 28, 28, 96),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.language,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: labelColor,
                  ),
                ),
                const SizedBox(height: 14),
                _SettingsDropdown<String>(
                  value: settingsProvider.locale.languageCode,
                  fillColor: fieldFillColor,
                  items: [
                    DropdownMenuItem(value: 'en', child: Text(l10n.english)),
                    DropdownMenuItem(value: 'ar', child: Text(l10n.arabic)),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      settingsProvider.changeLanguage(value);
                    }
                  },
                ),
                const SizedBox(height: 28),
                Text(
                  l10n.mode,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: labelColor,
                  ),
                ),
                const SizedBox(height: 14),
                _SettingsDropdown<ThemeMode>(
                  value: settingsProvider.themeMode,
                  fillColor: fieldFillColor,
                  items: [
                    DropdownMenuItem(
                      value: ThemeMode.light,
                      child: Text(l10n.light),
                    ),
                    DropdownMenuItem(
                      value: ThemeMode.dark,
                      child: Text(l10n.dark),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      settingsProvider.changeTheme(value);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SettingsDropdown<T> extends StatelessWidget {
  final T value;
  final Color fillColor;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  const _SettingsDropdown({
    required this.value,
    required this.fillColor,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 12),
      child: DropdownButtonFormField<T>(
        initialValue: value,
        items: items,
        onChanged: onChanged,
        dropdownColor: fillColor,
        icon: const Icon(
          Icons.keyboard_arrow_down,
          color: AppTheme.primaryBlue,
        ),
        style: const TextStyle(
          color: AppTheme.primaryBlue,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: fillColor,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          enabledBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: AppTheme.primaryBlue, width: 1.2),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: AppTheme.primaryBlue, width: 1.8),
          ),
        ),
      ),
    );
  }
}
