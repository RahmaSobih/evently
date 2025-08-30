// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get login => 'Login';

  @override
  String get createAccount => 'Create Account';

  @override
  String get logout => 'Logout';

  @override
  String get email => ' Email';

  @override
  String get password => 'Password ';

  @override
  String get name => 'Name';

  @override
  String get language => 'Language';

  @override
  String get darkTheme => 'Dark Theme';

  @override
  String get dontHaveAccount => 'Don’t Have Account ? ';

  @override
  String get alreadyHaveAccount => 'Already Have Account ?';
}
