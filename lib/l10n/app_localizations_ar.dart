// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get logout => 'تسجيل خروج';

  @override
  String get email => 'البريد الالكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get name => 'الاسم';

  @override
  String get language => 'اللغه';

  @override
  String get darkTheme => 'الوضع الداكن';

  @override
  String get dontHaveAccount => 'ليس عندك حساب ؟';

  @override
  String get alreadyHaveAccount => 'بالفعل يوجد حساب؟';
}
