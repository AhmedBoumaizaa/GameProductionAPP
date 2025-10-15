import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'pages/splash_screen.dart';
import 'pages/onboarding_screen.dart';
import 'pages/auth_page.dart';
import 'pages/signin_page.dart';
import 'pages/signup_page.dart';
import 'pages/forgot_password_page.dart';
import 'pages/reset_password_page.dart';
import 'pages/verification_code_page.dart';
import 'pages/success_page.dart';
import 'pages/homepage1.dart';
import 'pages/home_dashboard.dart';
import 'pages/nowplayingpage.dart';
import 'pages/qr_scanner_page.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Game Production App',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/onboarding': (context) => OnboardingScreen(),
        '/auth': (context) => AuthPage(),
        '/signin': (context) => SignInPage(),
        '/signup': (context) => SignUpPage(),
        '/forgot': (context) => ForgotPasswordPage(),
        '/reset': (context) => ResetPasswordPage(),
        '/verification': (context) => VerificationCodePage(),
        '/success': (context) => SuccessPage(),
        '/home': (context) => HomePage1(),
        '/dashboard': (context) => HomeDashboard(),
        '/nowplaying': (context) => NowPlayingPage(),
        '/qr': (context) => kIsWeb
            ? Scaffold(
                appBar: AppBar(title: const Text('QR Scanner')),
                body: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.qr_code, size: 80),
                      SizedBox(height: 16),
                      Text(
                        'QR Scanner not supported on Web!',
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              )
            : QrScannerPage(),
      },
    );
  }
}
