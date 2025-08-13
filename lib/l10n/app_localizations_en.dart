// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get title => 'Dashboard';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get errInvalidEmail => 'Enter a valid email';

  @override
  String get errShortPassword => 'Password too short';

  @override
  String get rememberMe => 'Remember me';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get dontHaveAccount => 'Don’t have an account?';

  @override
  String get signUp => 'Sign up';

  @override
  String get login => 'Login';

  @override
  String get searchHint => 'Search...';

  @override
  String get home => 'Home';

  @override
  String get promo => 'Promo';

  @override
  String get trending => 'Trending';

  @override
  String get notifications => 'Notifications';

  @override
  String get profile => 'Profile';

  @override
  String get chat => 'Chat';

  @override
  String get cart => 'Cart';

  @override
  String get filter => 'Filter';

  @override
  String get sort => 'Sort';

  @override
  String get tileView => 'Tile View';

  @override
  String get listView => 'List View';

  @override
  String get backToTop => 'Back to top';
}
