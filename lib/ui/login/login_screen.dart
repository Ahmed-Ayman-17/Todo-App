import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/l10n/app_localizations.dart';
import 'package:todo_app/providers/app_auth_provider.dart';
import 'package:todo_app/ui/common/custom_text_form_field.dart';
import 'package:todo_app/ui/home/home_screen.dart';
import 'package:todo_app/ui/register/register_screen.dart';
import 'package:todo_app/ui/utils/dialog_utils.dart';
import 'package:todo_app/ui/utils/validation_utils.dart';

class LoginScreen extends StatefulWidget {
  static const String routeName = 'login';

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    // تحقق من الـ Form أولاً
    if (_formKey.currentState?.validate() != true) return;

    // اجيب الـ provider بدون listen لأن في دالة وليس في الـ build
    final authProvider =
        Provider.of<AppAuthProvider>(context, listen: false);

    // اعرض Loading Dialog أثناء انتظار Firebase
    DialogUtils.showLoadingDialog(context);

    try {
      // الكلام مع Firebase عبر الـ Provider مش مباشرةً
      UserCredential credential =
          await authProvider.signInWithEmailAndPassword(
        _emailController.text.trim(),
        _passwordController.text,
      );

      // أخبر الـ Provider بالـ User المسجّل دخوله
      if (credential.user != null) {
        authProvider.login(credential.user!);
      }

      if (!mounted) return;
      // أخفِ الـ Loading
      DialogUtils.hideDialog(context);

      // انتقل للـ HomeScreen بدون إمكانية الرجوع (pushReplacement)
      Navigator.pushReplacementNamed(context, HomeScreen.routeName);
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      // أخفِ الـ Loading أولاً
      DialogUtils.hideDialog(context);

      // اعرض رسالة الخطأ المناسبة
      DialogUtils.showMessage(
        context,
        message: _getLoginErrorMessage(e.code),
        posBottomTitle: 'OK',
        posBottomAction: () =>
            Navigator.of(context, rootNavigator: true).pop(),
      );
    }
  }

  // ترجمة أكواد أخطاء Login لرسائل مفهومة
  // الأخطاء مختلفة عن أخطاء Register
  String _getLoginErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No account found with this email address.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'invalid-email':
        return 'Invalid email address format.';
      case 'user-disabled':
        return 'This account has been disabled. Contact support.';
      case 'invalid-credential':
        return 'Invalid email or password. Please check and try again.';
      case 'too-many-requests':
        return 'Too many failed attempts. Please try again later.';
      default:
        return 'Login failed. Please try again.\n(Error: $code)';
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: const Color(0xFF004182),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 30),

                // Route Logo
                Center(
                  child: Image.asset(
                    'assets/Route_Logo.png',
                    height: 80,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Text(
                        'Route',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 2,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 35),

                // Welcome Headings
                Text(
                  l10n.welcomeBack,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.signInPrompt,
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 30),

                // Email Field
                CustomTextFormField(
                  label: l10n.emailAddress,
                  hintText: l10n.enterYourEmail,
                  controller: _emailController,
                  validator: AppValidator.validateEmail,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),

                // Password Field
                CustomTextFormField(
                  label: l10n.password,
                  hintText: l10n.enterYourPassword,
                  controller: _passwordController,
                  validator: AppValidator.validatePassword,
                  isPassword: true,
                ),
                const SizedBox(height: 12),

                // Forgot Password
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () {
                      // Forgot password — placeholder
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.zero,
                    ),
                    child: Text(
                      l10n.forgotPassword,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Login Button
                ElevatedButton(
                  onPressed: _login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF004182),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 2,
                  ),
                  child: Text(
                    l10n.login,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                // Don't have an account? Create Account
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      l10n.dontHaveAccount,
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    InkWell(
                      onTap: () {
                        // pushNamed علشان يقدر يرجع من Register للـ Login
                        Navigator.pushNamed(context, RegisterScreen.routeName);
                      },
                      child: Text(
                        l10n.createAccount,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
