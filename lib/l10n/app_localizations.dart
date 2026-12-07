import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// App-wide English and Arabic localization strings.
class AppLocalizations {
  final Locale locale;

  const AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        const AppLocalizations(Locale('en'));
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [Locale('en'), Locale('ar')];

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appTitle': 'TODO APP',
      'toDoList': 'To Do List',
      'settings': 'Settings',
      'taskTitle': 'Task title',
      'taskDescription': 'Task Description',
      'taskDetails': 'Task details',
      'taskDate': 'Task Date',
      'taskTime': 'Task Time',
      'selectDate': 'select date',
      'selectTime': 'select time',
      'addTask': 'AddTask',
      'editTask': 'Edit Task',
      'saveChanges': 'Save Changes',
      'done': 'Done!',
      'delete': 'delete',
      'noTasksForThisDay': 'No tasks for this day',
      'pleaseSignInToViewTasks': 'Please sign in to view your tasks.',
      'mustBeLoggedInToAdd': 'You must be logged in to add a task.',
      'mustBeLoggedInToUpdate': 'You must be logged in to update a task.',
      'mustBeLoggedInToDelete': 'You must be logged in to delete a task.',
      'taskAddedSuccessfully': 'Task added successfully',
      'taskUpdatedSuccessfully': 'Task updated successfully',
      'pleaseWait': 'Please wait...',
      'addingTaskPleaseWait': 'Adding task, please wait...',
      'savingChangesPleaseWait': 'Saving changes, please wait...',
      'deleteTaskConfirmation': 'Are you sure you want to delete this task?',
      'confirm': 'Confirm',
      'no': 'No',
      'ok': 'OK',
      'cancel': 'Cancel',
      'retry': 'Retry',
      'logout': 'Logout',
      'logoutConfirmation': 'Are you sure you want to log out?',
      'somethingWentWrong': 'Something went wrong',
      'enterTaskTitle': 'Please enter task title',
      'enterTaskDescription': 'Please enter task description',
      'selectTaskDate': 'Please select a date',
      'selectTaskTime': 'Please select a time',
      'language': 'Language',
      'english': 'English',
      'arabic': 'العربية',
      'mode': 'Mode',
      'light': 'Light',
      'dark': 'Dark',
      'toDo': 'TO DO',
      'supervisedBy': 'supervised by Mohamed Nabil',
      'welcomeBack': 'Welcome Back To Route',
      'signInPrompt': 'Please sign in with your mail',
      'emailAddress': 'E-mail address',
      'enterYourEmail': 'enter your email',
      'password': 'Password',
      'enterYourPassword': 'enter your password',
      'forgotPassword': 'Forgot password',
      'login': 'Login',
      'dontHaveAccount': "Don't have an account? ",
      'createAccount': 'Create Account',
      'fullName': 'Full Name',
      'enterFullName': 'enter your full name',
      'mobileNumber': 'Mobile Number',
      'enterMobile': 'enter your mobile no.',
      'confirmPassword': 'Confirm Password',
      'reenterPassword': 're-enter your password',
      'signUp': 'Sign up',
      'alreadyHaveAccount': 'Already have an account? ',
      'accountCreatedSuccess': 'Account created successfully! Please log in.',
    },
    'ar': {
      'appTitle': 'تطبيق المهام',
      'toDoList': 'قائمة المهام',
      'settings': 'الإعدادات',
      'taskTitle': 'عنوان المهمة',
      'taskDescription': 'تفاصيل المهمة',
      'taskDetails': 'تفاصيل المهمة',
      'taskDate': 'تاريخ المهمة',
      'taskTime': 'وقت المهمة',
      'selectDate': 'اختر التاريخ',
      'selectTime': 'اختر الوقت',
      'addTask': 'إضافة مهمة',
      'editTask': 'تعديل المهمة',
      'saveChanges': 'حفظ التعديلات',
      'done': 'تمت!',
      'delete': 'حذف',
      'noTasksForThisDay': 'لا توجد مهام لهذا اليوم',
      'pleaseSignInToViewTasks': 'يرجى تسجيل الدخول لعرض مهامك.',
      'mustBeLoggedInToAdd': 'يجب تسجيل الدخول لإضافة مهمة.',
      'mustBeLoggedInToUpdate': 'يجب تسجيل الدخول لتعديل المهمة.',
      'mustBeLoggedInToDelete': 'يجب تسجيل الدخول لحذف المهمة.',
      'taskAddedSuccessfully': 'تمت إضافة المهمة بنجاح',
      'taskUpdatedSuccessfully': 'تم تحديث المهمة بنجاح',
      'pleaseWait': 'يرجى الانتظار...',
      'addingTaskPleaseWait': 'جارٍ إضافة المهمة...',
      'savingChangesPleaseWait': 'جارٍ حفظ التعديلات...',
      'deleteTaskConfirmation': 'هل أنت متأكد أنك تريد حذف هذه المهمة؟',
      'confirm': 'تأكيد',
      'no': 'لا',
      'ok': 'حسناً',
      'cancel': 'إلغاء',
      'retry': 'إعادة المحاولة',
      'logout': 'تسجيل الخروج',
      'logoutConfirmation': 'هل أنت متأكد من تسجيل الخروج؟',
      'somethingWentWrong': 'حدث خطأ ما',
      'enterTaskTitle': 'يرجى إدخال عنوان المهمة',
      'enterTaskDescription': 'يرجى إدخال تفاصيل المهمة',
      'selectTaskDate': 'يرجى اختيار التاريخ',
      'selectTaskTime': 'يرجى اختيار الوقت',
      'language': 'اللغة',
      'english': 'English',
      'arabic': 'العربية',
      'mode': 'المظهر',
      'light': 'نهاري',
      'dark': 'ليلي',
      'toDo': 'TO DO',
      'supervisedBy': 'supervised by Mohamed Nabil',
      'welcomeBack': 'مرحباً بعودتك إلى Route',
      'signInPrompt': 'يرجى تسجيل الدخول ببريدك الإلكتروني',
      'emailAddress': 'البريد الإلكتروني',
      'enterYourEmail': 'أدخل بريدك الإلكتروني',
      'password': 'كلمة المرور',
      'enterYourPassword': 'أدخل كلمة المرور',
      'forgotPassword': 'نسيت كلمة المرور؟',
      'login': 'تسجيل الدخول',
      'dontHaveAccount': 'ليس لديك حساب؟ ',
      'createAccount': 'إنشاء حساب',
      'fullName': 'الاسم الكامل',
      'enterFullName': 'أدخل اسمك الكامل',
      'mobileNumber': 'رقم الهاتف',
      'enterMobile': 'أدخل رقم هاتفك',
      'confirmPassword': 'تأكيد كلمة المرور',
      'reenterPassword': 'أعد إدخال كلمة المرور',
      'signUp': 'إنشاء حساب',
      'alreadyHaveAccount': 'لديك حساب بالفعل؟ ',
      'accountCreatedSuccess': 'تم إنشاء الحساب بنجاح! يرجى تسجيل الدخول.',
    },
  };

  String _get(String key) {
    final map =
        _localizedValues[locale.languageCode] ?? _localizedValues['en']!;
    return map[key] ?? _localizedValues['en']![key] ?? key;
  }

  String get appTitle => _get('appTitle');
  String get toDoList => _get('toDoList');
  String get settings => _get('settings');
  String get taskTitle => _get('taskTitle');
  String get taskDescription => _get('taskDescription');
  String get taskDetails => _get('taskDetails');
  String get taskDate => _get('taskDate');
  String get taskTime => _get('taskTime');
  String get selectDate => _get('selectDate');
  String get selectTime => _get('selectTime');
  String get addTask => _get('addTask');
  String get editTask => _get('editTask');
  String get saveChanges => _get('saveChanges');
  String get done => _get('done');
  String get delete => _get('delete');
  String get noTasksForThisDay => _get('noTasksForThisDay');
  String get pleaseSignInToViewTasks => _get('pleaseSignInToViewTasks');
  String get mustBeLoggedInToAdd => _get('mustBeLoggedInToAdd');
  String get mustBeLoggedInToUpdate => _get('mustBeLoggedInToUpdate');
  String get mustBeLoggedInToDelete => _get('mustBeLoggedInToDelete');
  String get taskAddedSuccessfully => _get('taskAddedSuccessfully');
  String get taskUpdatedSuccessfully => _get('taskUpdatedSuccessfully');
  String get pleaseWait => _get('pleaseWait');
  String get addingTaskPleaseWait => _get('addingTaskPleaseWait');
  String get savingChangesPleaseWait => _get('savingChangesPleaseWait');
  String get deleteTaskConfirmation => _get('deleteTaskConfirmation');
  String get confirm => _get('confirm');
  String get no => _get('no');
  String get ok => _get('ok');
  String get cancel => _get('cancel');
  String get retry => _get('retry');
  String get logout => _get('logout');
  String get logoutConfirmation => _get('logoutConfirmation');
  String get somethingWentWrong => _get('somethingWentWrong');
  String get enterTaskTitle => _get('enterTaskTitle');
  String get enterTaskDescription => _get('enterTaskDescription');
  String get selectTaskDate => _get('selectTaskDate');
  String get selectTaskTime => _get('selectTaskTime');
  String get language => _get('language');
  String get english => _get('english');
  String get arabic => _get('arabic');
  String get mode => _get('mode');
  String get light => _get('light');
  String get dark => _get('dark');
  String get toDo => _get('toDo');
  String get supervisedBy => _get('supervisedBy');
  String get welcomeBack => _get('welcomeBack');
  String get signInPrompt => _get('signInPrompt');
  String get emailAddress => _get('emailAddress');
  String get enterYourEmail => _get('enterYourEmail');
  String get password => _get('password');
  String get enterYourPassword => _get('enterYourPassword');
  String get forgotPassword => _get('forgotPassword');
  String get login => _get('login');
  String get dontHaveAccount => _get('dontHaveAccount');
  String get createAccount => _get('createAccount');
  String get fullName => _get('fullName');
  String get enterFullName => _get('enterFullName');
  String get mobileNumber => _get('mobileNumber');
  String get enterMobile => _get('enterMobile');
  String get confirmPassword => _get('confirmPassword');
  String get reenterPassword => _get('reenterPassword');
  String get signUp => _get('signUp');
  String get alreadyHaveAccount => _get('alreadyHaveAccount');
  String get accountCreatedSuccess => _get('accountCreatedSuccess');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) =>
      false;
}

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
