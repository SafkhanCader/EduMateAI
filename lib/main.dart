import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart'; // ✅ NEW

// Import your UI screens
import 'package:my_app_2/ui/splash_screen.dart';
import 'package:my_app_2/ui/onboarding_screen.dart';
import 'package:my_app_2/ui/login_screen.dart';
import 'package:my_app_2/ui/signup_screen.dart';
import 'package:my_app_2/ui/reset_password_screen.dart';
import 'package:my_app_2/ui/home_screen.dart';
import 'package:my_app_2/ui/chat_screen.dart';
import 'package:my_app_2/ui/user_info_applet_screen.dart';
import 'package:my_app_2/ui/science/science_page.dart';
import 'package:my_app_2/ui/profile_page.dart';
import 'package:my_app_2/ui/flashcards_page.dart';

import 'package:my_app_2/services/theme_controller.dart';
import 'ui/support/about_page.dart';
import 'ui/support/help_support_page.dart';
import 'ui/support/terms_page.dart';
import 'ui/support/privacy_policy_page.dart';

import 'package:my_app_2/ui/test/test_page.dart';
import 'package:my_app_2/ui/test/gcse/gcse_page.dart';
import 'package:my_app_2/ui/test/gcse/english.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeController(), // ✅ Provider wrapper
      child: const EduMateAIApp(),
    ),
  );
}

class EduMateAIApp extends StatelessWidget {
  const EduMateAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = context.watch<ThemeController>(); // ✅ Listen for changes

    return MaterialApp(
      title: 'EduMateAI',
      debugShowCheckedModeBanner: false,
      themeMode: themeController.mode, // ✅ Controlled by toggle
      theme: ThemeData(
        primarySwatch: Colors.teal,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.teal,
        switchTheme: const SwitchThemeData(
        thumbColor: WidgetStatePropertyAll(Colors.teal),
      ),
      ),
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (_) => const SplashScreen(),
        OnboardingScreen.routeName: (_) => const OnboardingScreen(),
        LoginScreen.routeName: (_) => const LoginScreen(),
        SignupScreen.routeName: (_) => const SignupScreen(),
        ResetPasswordScreen.routeName: (_) => const ResetPasswordScreen(),
        HomeScreen.routeName: (_) => const HomeScreen(),
        ChatScreen.routeName: (_) => const ChatScreen(),
        UserInfoAppletScreen.routeName: (_) => const UserInfoAppletScreen(),
        SciencePage.routeName: (_) => const SciencePage(),
        ProfilePage.routeName: (context) => const ProfilePage(username: 'Guest'),
        FlashcardsPage.routeName: (context) => const FlashcardsPage(),
        AboutPage.routeName: (_) => const AboutPage(),
        HelpSupportPage.routeName: (_) => const HelpSupportPage(),
        TermsPage.routeName: (_) => const TermsPage(),
        PrivacyPolicyPage.routeName: (_) => const PrivacyPolicyPage(),

        TestPage.routeName: (context) => const TestPage(),
        GCSEPage.routeName: (_) => const GCSEPage(),
        GCSEEnglishPage.routeName: (context) => const GCSEEnglishPage(),
        '/gcse-english-language': (context) => const GCSEEnglishPage(),
      },
    );
  }
}

