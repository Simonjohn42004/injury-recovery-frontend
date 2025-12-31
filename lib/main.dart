import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Ensure font loading
import 'core/theme/app_theme.dart';
import 'presentation/screens/splash_screen.dart';
import 'presentation/screens/login_screen.dart';
import 'presentation/screens/home_dashboard.dart';
import 'presentation/screens/exercise_screen.dart';
import 'presentation/screens/sensor_progress_screen.dart';
import 'presentation/screens/progress_history_screen.dart';

import 'presentation/screens/voma/voma_category_screen.dart';
import 'presentation/screens/voma/voma_task_list_screen.dart';
import 'presentation/screens/voma/voma_task_execution_screen.dart';
import 'data/models/voma_task_model.dart'; // For casting arguments

void main() {
  runApp(const InjuryRecoveryApp());
}

class InjuryRecoveryApp extends StatelessWidget {
  const InjuryRecoveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RecoveryMate',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeDashboard(),
        '/exercise-list': (context) => const ExerciseScreen(),
        '/sensor-progress': (context) => const SensorProgressScreen(),
        '/history': (context) => const ProgressHistoryScreen(),
        '/voma-categories': (context) => const VomaCategoryScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/voma-tasks') {
          final category = settings.arguments as VomaCategory;
          return MaterialPageRoute(
            builder: (context) => VomaTaskListScreen(category: category),
          );
        }
        if (settings.name == '/voma-execution') {
          final task = settings.arguments as VomaTask;
          return MaterialPageRoute(
            builder: (context) => VomaTaskExecutionScreen(task: task),
          );
        }
        return null;
      },
    );
  }
}
