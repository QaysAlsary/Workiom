import 'package:flutter/material.dart';
import 'package:workiom/screens/company_screen.dart';
import 'package:workiom/screens/email_password_screen.dart';
import 'package:workiom/screens/intro_screen.dart';
import 'package:workiom/screens/success_screen.dart';

class Routes {
  static const intro = '/';
  static const emailPassword = '/email-password';
  static const company = '/company';
  static const success = '/success';

  static Map<String, WidgetBuilder> routes = {
    intro: (_) => const IntroScreen(),
    emailPassword: (_) => const EmailPasswordScreen(),
    company: (_) => const CompanyScreen(),
    success: (_) => const SuccessScreen(),
  };
}
