import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/l10n/app_localizations.dart';
import 'package:todo_app/providers/app_auth_provider.dart';
import 'package:todo_app/ui/home/add_task/add_task_bottom_sheet.dart';
import 'package:todo_app/ui/home/list/task_list_screen.dart';
import 'package:todo_app/ui/home/setting/setting_screen.dart';
import 'package:todo_app/ui/login/login_screen.dart';
import 'package:todo_app/ui/utils/app_theme.dart';
import 'package:todo_app/ui/utils/dialog_utils.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "home";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTapIndex = 0;

  var tabs = [const ListScreen(), const SettingScreen()];

  Future<void> _logout() async {
    final l10n = context.l10n;
    DialogUtils.showMessage(
      context,
      message: l10n.logoutConfirmation,
      posBottomTitle: l10n.logout,
      posBottomAction: () async {
        Navigator.of(context, rootNavigator: true).pop();
        DialogUtils.showLoadingDialog(context, message: l10n.pleaseWait);

        await Provider.of<AppAuthProvider>(context, listen: false).signOut();

        if (!mounted) return;
        DialogUtils.hideDialog(context);

        Navigator.pushReplacementNamed(context, LoginScreen.routeName);
      },
      negBottomTitle: l10n.cancel,
    );
  }

  Future<void> _showAddTaskBottomSheet() async {
    final taskAdded = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => const AddTaskBottomSheet(),
    );

    if (taskAdded == true && mounted) {
      setState(() {
        selectedTapIndex = 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final barSurface = isDark ? AppTheme.darkSurface : Colors.white;
    final appBarFgColor =
        Theme.of(context).appBarTheme.foregroundColor ?? Colors.white;

    return Scaffold(
      appBar: AppBar(
        title: Text(selectedTapIndex == 0 ? l10n.toDoList : l10n.settings),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _logout,
            icon: Icon(Icons.logout, color: appBarFgColor),
            tooltip: l10n.logout,
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        shape: StadiumBorder(
          side: BorderSide(color: barSurface, width: 4),
        ),
        onPressed: _showAddTaskBottomSheet,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomAppBar(
        color: barSurface,
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        child: BottomNavigationBar(
          currentIndex: selectedTapIndex,
          onTap: (newSelectedIndex) {
            setState(() {
              selectedTapIndex = newSelectedIndex;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.list), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: ''),
          ],
        ),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        child: KeyedSubtree(
          key: ValueKey(selectedTapIndex),
          child: tabs[selectedTapIndex],
        ),
      ),
    );
  }
}
