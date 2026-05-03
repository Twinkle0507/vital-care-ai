import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/avatar_screen.dart';
import 'screens/home_screen.dart';
import 'screens/form_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/health_screen.dart';
import 'screens/hearf_rate_screen.dart';
import 'screens/history_screen.dart';
import 'screens/members_screen.dart';
import 'screens/routine_screen.dart';
import 'screens/chat_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: '/',

      routes: {
        '/': (context) => SplashScreen(),
        '/login': (context) => LoginScreen(),
        '/signup': (context) => SignupScreen(),
        '/form': (context) => FormScreen(),
        '/home': (context) => HomeScreen(),
        '/avatar': (context) => AvatarScreen(),
        '/health': (context) => HealthScreen(),
        '/heartrate': (context) => HeartRateScreen(), 
        '/history': (context) => HistoryScreen(),
        '/members': (context) => MembersScreen(),
        '/routine': (context) => RoutineScreen(),
        '/ChatScreen': (context) => ChatScreen(),
      },
    );
  }
}