import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injury_recovery_app/bloc/angle_bloc.dart';
import 'package:injury_recovery_app/data/services/angle_services.dart';
import 'package:injury_recovery_app/vomas_test_screen.dart';

void main() {
  runApp(const InjuryRecoveryApp());
}

class InjuryRecoveryApp extends StatelessWidget {
  const InjuryRecoveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AngleBloc(AngleService()),
      child: MaterialApp(
        title: 'VOMAS Test',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.light(), // Use your AppTheme if imported
        home: const VomasTestScreen(), // 👈 DIRECTLY TEST SCREEN
      ),
    );
  }
}
