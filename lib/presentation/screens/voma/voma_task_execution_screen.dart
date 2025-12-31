import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/voma_task_model.dart';

class VomaTaskExecutionScreen extends StatefulWidget {
  final VomaTask task;

  const VomaTaskExecutionScreen({super.key, required this.task});

  @override
  State<VomaTaskExecutionScreen> createState() =>
      _VomaTaskExecutionScreenState();
}

class _VomaTaskExecutionScreenState extends State<VomaTaskExecutionScreen> {
  // Simulation State
  double _currentAngle = 0.0;
  double _currentStability = 0.0;
  bool _isCompleted = false;
  Timer? _simulationTimer;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _startSimulation();
  }

  @override
  void dispose() {
    _simulationTimer?.cancel();
    super.dispose();
  }

  void _startSimulation() {
    _simulationTimer = Timer.periodic(const Duration(milliseconds: 100), (
      timer,
    ) {
      if (_isCompleted) return;

      setState(() {
        // Move towards target with some noise
        double target = widget.task.targetAngle;
        double step = (target - _currentAngle) * 0.05; // Smooth approach
        double noise =
            (_random.nextDouble() - 0.5) * 5; // +/- 2.5 degrees noise

        _currentAngle += step + noise;

        // Stability varies around 60-90
        _currentStability = 70 + (_random.nextDouble() * 25);

        // Check for completion
        // If angle is within 10 degrees and stability is good
        if ((_currentAngle - target).abs() < 10 &&
            _currentStability > widget.task.targetStability) {
          _completeTask();
        }
      });
    });
  }

  void _completeTask() {
    _isCompleted = true;
    _simulationTimer?.cancel();
    // Confetti or visual cue could go here
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        title: Text(widget.task.title),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildInstructions(),
            const Spacer(),
            if (_isCompleted) _buildCompletionState() else _buildLiveMetrics(),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _buildInstructions() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(
            Icons.info_outline_rounded,
            size: 40,
            color: AppColors.medicalBlue,
          ),
          const SizedBox(height: 16),
          Text(
            widget.task.description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              color: AppColors.textPrimary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildTargetBadge('Angle', '${widget.task.targetAngle.toInt()}°'),
              _buildTargetBadge(
                'Stability',
                '${widget.task.targetStability.toInt()}%',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTargetBadge(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.lightBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveMetrics() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 200,
              height: 200,
              child: CircularProgressIndicator(
                value: (_currentAngle / 180).clamp(0.0, 1.0),
                strokeWidth: 15,
                backgroundColor: Colors.grey.shade200,
                valueColor: const AlwaysStoppedAnimation(AppColors.medicalBlue),
              ),
            ),
            Column(
              children: [
                Text(
                  '${_currentAngle.toInt()}°',
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const Text(
                  'Current Angle',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 32),
        const Text(
          'Perform the movement...',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildCompletionState() {
    return Column(
      children: [
        const Icon(
          Icons.check_circle_rounded,
          size: 80,
          color: AppColors.softGreen,
        ),
        const SizedBox(height: 24),
        const Text(
          'Completed !!',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Great job reaching the target.',
          style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 32),
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.softGreen,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
          ),
          child: const Text('Done', style: TextStyle(fontSize: 18)),
        ),
      ],
    );
  }
}
