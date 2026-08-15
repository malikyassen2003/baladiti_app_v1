import 'package:baladiti_app/screens/auth/sign_in_screen.dart';
import 'package:baladiti_app/screens/auth/sign_up_screen.dart';
import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';
import 'screens/home_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/support/support_screen.dart';
import 'screens/complaints/my_complaints_screen.dart';
import 'screens/complaints/add_complaint_screen.dart';

final Map<String, WidgetBuilder> routes = {
  '/welcome': (context) => const WelcomeScreen(),
  '/sign_in': (context) => const SignInScreen(),
  '/sign_up': (context) => const SignUpScreen(),
  '/home': (context) => const HomeScreen(),
  '/settings': (context) => const SettingsScreen(),
  '/support': (context) => const SupportScreen(),
  '/my_complaints': (context) => const MyComplaintsScreen(),
  '/add_complaint': (context) => const AddComplaintScreen(),
  
};