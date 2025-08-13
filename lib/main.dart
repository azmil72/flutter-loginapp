// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'pages/login_page.dart';
import 'pages/dashboard_page.dart';
import 'pages/user_profile_page.dart';
import 'pages/error_page.dart';
import 'services/local_auth_service.dart';
import 'widgets/theme_service.dart';

void main() {
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    // optionally: log to server
  };
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isLoading = true;
  bool _isLoggedIn = false;
  late ThemeService _themeService;
  
  @override
  void initState() {
    super.initState();
    _themeService = ThemeService();
    _initializeApp();
  }
  
  Future<void> _initializeApp() async {
    await _themeService.loadTheme();
    final isLoggedIn = await LocalAuthService.isLoggedIn();
    setState(() {
      _isLoggedIn = isLoggedIn;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return MaterialApp(
        home: Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('Loading...'),
              ],
            ),
          ),
        ),
      );
    }
    
    return ListenableBuilder(
      listenable: _themeService,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Login App',
          theme: ThemeService.lightTheme,
          darkTheme: ThemeService.darkTheme,
          themeMode: _themeService.themeMode,
          initialRoute: _isLoggedIn ? '/dashboard' : '/login',
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en'), Locale('id')],
          routes: {
            '/login': (_) => const LoginPage(),
            '/dashboard': (_) => const DashboardPage(),
            '/user_profile': (_) => const UserProfilePage(),
            '/error_login': (_) => const ErrorPage(message: "Failed to Login"),
          },
          onUnknownRoute: (_) => MaterialPageRoute(
            builder: (_) => const ErrorPage(message: '404 - Page not found'),
          ),
        );
      },
    );
  }
}
