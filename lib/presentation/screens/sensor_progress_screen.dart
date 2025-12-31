import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/sensor_data_model.dart';
import '../../data/services/mock_data_service.dart';

class SensorProgressScreen extends StatefulWidget {
  const SensorProgressScreen({super.key});

  @override
  State<SensorProgressScreen> createState() => _SensorProgressScreenState();
}

class _SensorProgressScreenState extends State<SensorProgressScreen> {
  final MockDataService _dataService = MockDataService();
  late Stream<SensorData> _sensorStream;
  List<FlSpot> _angleSpots = [];
  double _lastAngle = 0;

  @override
  void initState() {
    super.initState();
    _sensorStream = _dataService.sensorStream;
  }

  // Update chart data
  void _updateChartData(SensorData data) {
    setState(() {
      final double x = DateTime.now().millisecondsSinceEpoch.toDouble();
      _angleSpots.add(FlSpot(x, data.angle));

      // Keep only last 50 points
      if (_angleSpots.length > 50) {
        _angleSpots.removeAt(0);
      }
      _lastAngle = data.angle;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Session'), centerTitle: true),
      body: StreamBuilder<SensorData>(
        stream: _sensorStream,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            // Side effect in build is bad practice usually, but for simple mock demo it updates the chart state
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) _updateChartData(snapshot.data!);
            });

            final data = snapshot.data!;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Live Feedback Card
                  _buildSensorCard(data),
                  const SizedBox(height: 24),
                  // Live Chart Card
                  _buildChartCard(),
                  const SizedBox(height: 24),
                  // Progress Chart (Simulated history for this session)
                  _buildSessionProgressCard(),
                ],
              ),
            );
          } else {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text("Connecting to sensor..."),
                ],
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildSensorCard(SensorData data) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      color: data.isCorrect
          ? AppColors.softGreen.withOpacity(0.1)
          : AppColors.warningAmber.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Knee Angle',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                    Text(
                      '${data.angle.toStringAsFixed(1)}°',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: data.isCorrect
                        ? AppColors.softGreen
                        : AppColors.warningAmber,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    data.isCorrect ? 'Correct' : 'Adjust',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMetricItem(
                  'Velocity',
                  '${data.velocity.toStringAsFixed(1)} m/s',
                  Icons.speed,
                ),
                _buildMetricItem(
                  'Stability',
                  '${data.stability.toStringAsFixed(0)}%',
                  Icons.show_chart,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: AppColors.medicalBlue, size: 28),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildChartCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Live Angle Tracking',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  minY: 0,
                  maxY: 130, // Max angle assumption
                  lineBarsData: [
                    LineChartBarData(
                      spots: _angleSpots,
                      isCurved: true,
                      color: AppColors.medicalBlue,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        color: AppColors.medicalBlue.withOpacity(0.1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSessionProgressCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Session Progress',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Great job! You\'ve maintained 85% accuracy.',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: const LinearProgressIndicator(
                minHeight: 12,
                value: 0.7,
                backgroundColor: AppColors.lightBackground,
                valueColor: AlwaysStoppedAnimation(AppColors.medicalTeal),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
