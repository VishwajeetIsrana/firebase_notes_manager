import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_notes_manager/core/theme/app_theme.dart';
import 'package:firebase_notes_manager/core/utils/validators.dart';

void main() {
  group('Validators', () {
    test('validateName returns null for valid name', () {
      expect(Validators.validateName('John Doe'), isNull);
    });

    test('validateName returns error for empty name', () {
      expect(Validators.validateName(''), isNotNull);
    });

    test('validateEmail returns null for valid email', () {
      expect(Validators.validateEmail('test@example.com'), isNull);
    });

    test('validateEmail returns error for invalid email', () {
      expect(Validators.validateEmail('invalid-email'), isNotNull);
    });

    test('validatePassword returns null for 6+ chars', () {
      expect(Validators.validatePassword('123456'), isNull);
    });

    test('validatePassword returns error for short password', () {
      expect(Validators.validatePassword('12'), isNotNull);
    });

    test('validateConfirmPassword returns null when matching', () {
      expect(Validators.validateConfirmPassword('pass123', 'pass123'), isNull);
    });

    test('validateConfirmPassword returns error when not matching', () {
      expect(Validators.validateConfirmPassword('pass123', 'pass456'), isNotNull);
    });

    test('validateNoteTitle returns null for non-empty title', () {
      expect(Validators.validateNoteTitle('My Note'), isNull);
    });

    test('validateNoteTitle returns error for empty title', () {
      expect(Validators.validateNoteTitle(''), isNotNull);
    });
  });

  group('AppTheme', () {
    test('lightTheme is not null', () {
      expect(AppTheme.lightTheme, isNotNull);
    });
  });
}
