// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get title => '仪表板';

  @override
  String get email => '电子邮件';

  @override
  String get password => '密码';

  @override
  String get errInvalidEmail => '请输入有效的电子邮件地址';

  @override
  String get errShortPassword => '密码太短';

  @override
  String get rememberMe => '记住我';

  @override
  String get forgotPassword => '忘记密码？';

  @override
  String get dontHaveAccount => '还没有账号？';

  @override
  String get signUp => '注册';

  @override
  String get login => '登录';

  @override
  String get searchHint => '搜索…';

  @override
  String get home => '首页';

  @override
  String get promo => '促销';

  @override
  String get trending => '热门';

  @override
  String get notifications => '通知';

  @override
  String get profile => '个人资料';

  @override
  String get chat => '聊天';

  @override
  String get cart => '购物车';

  @override
  String get filter => '筛选';

  @override
  String get sort => '排序';

  @override
  String get tileView => '网格视图';

  @override
  String get listView => '列表视图';

  @override
  String get backToTop => '返回顶部';
}
