import 'package:flutter/material.dart';
// 1. Agregamos estos nuevos imports para Facebook
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:raizly/screens/fake_email_inbox_screen.dart';
import 'package:raizly/screens/fake_messages_inbox_screen.dart';
import 'package:raizly/screens/forgot_password_email_2_screen.dart';
import 'package:raizly/screens/forgot_password_email_screen.dart';
import 'package:raizly/screens/forgot_password_phone_2_screen.dart';
import 'package:raizly/screens/forgot_password_phone_screen.dart';
import 'package:raizly/screens/privacy_screen.dart';
import 'package:raizly/screens/profile_setup_screen.dart';
import 'package:raizly/screens/reset_password_screen.dart';
import 'package:raizly/screens/settings_screen.dart';
import 'package:raizly/screens/terms_screen.dart';

// Screens
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/forgot_password.dart';
import 'screens/user_home.dart';

// 2. Modificamos el main para que sea async
void main() async {
  // 3. Esto es obligatorio para que Flutter no falle al iniciar
  WidgetsFlutterBinding.ensureInitialized();

  // 4. Inicializamos Facebook si estamos en Web
  if (kIsWeb) {
    await FacebookAuth.i.webAndDesktopInitialize(
      appId: "894183680275623", // <--- PEGA TU NÚMERO DE META AQUÍ
      cookie: true,
      xfbml: true,
      version: "v15.0",
    );
  }

  runApp(const RaizlyApp());
}

class RaizlyApp extends StatelessWidget {
  const RaizlyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Raizly',
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/profile': (context) => const ProfileSetupScreen(),
        '/register': (context) => const RegisterScreen(),
        '/forgot': (context) => const ForgotPasswordScreen(),
        '/home': (context) => const UserHomeScreen(),
        '/forgot-email': (_) => const ForgotPasswordEmailScreen(),
        '/forgot-email-2': (context) => const ForgotPasswordEmail2Screen(),
        '/forgot-phone': (_) => const ForgotPasswordPhoneScreen(),
        '/forgot-phone-2': (context) => const ForgotPasswordPhone2Screen(),
        '/reset-password': (_) => const ResetPasswordScreen(),
        '/forgot-password': (context) => const ForgotPasswordScreen(),
        '/terms': (context) => const TermsScreen(),
        '/privacy': (context) => const PrivacyScreen(),
        '/fake-inbox': (context) => const FakeEmailInboxScreen(),
        '/fake-inbox-messages': (context) => const FakeMessagesInboxScreen(),
        '/settings': (context) => const SettingsScreen(nombre: "Usuario"),
      },
    );
  }
}