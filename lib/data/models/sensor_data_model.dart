class SensorData {
  final double angle; // e.g., Knee flexion angle
  final double velocity; // e.g., Movement speed
  final double stability; // e.g., Balance score 0-100
  final bool isCorrect; // Movement correctness
  final DateTime timestamp;

  const SensorData({
    required this.angle,
    required this.velocity,
    required this.stability,
    required this.isCorrect,
    required this.timestamp,
  });

  @override
  String toString() {
    return 'SensorData(angle: ${angle.toStringAsFixed(1)}, stability: ${stability.toStringAsFixed(1)})';
  }
}
