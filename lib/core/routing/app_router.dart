import 'package:flutter/material.dart';
import 'package:firebase_notes_manager/domain/entities/note.dart';
import 'package:firebase_notes_manager/presentation/screens/auth/login_screen.dart';
import 'package:firebase_notes_manager/presentation/screens/auth/signup_screen.dart';
import 'package:firebase_notes_manager/presentation/screens/dashboard/dashboard_screen.dart';
import 'package:firebase_notes_manager/presentation/screens/notes/add_edit_note_screen.dart';

class AppRouter {
  static const String login = '/login';
  static const String signup = '/signup';
  static const String dashboard = '/dashboard';
  static const String addEditNote = '/add-edit-note';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      case addEditNote:
        final note = settings.arguments as Note?;
        return MaterialPageRoute(
          builder: (_) => AddEditNoteScreen(note: note),
        );
      default:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
    }
  }
}
