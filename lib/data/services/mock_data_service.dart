import 'dart:async';
import 'dart:math';
import '../models/exercise_model.dart';
import '../models/sensor_data_model.dart';
import '../models/voma_task_model.dart';

class MockDataService {
  // Singleton
  static final MockDataService _instance = MockDataService._internal();
  factory MockDataService() => _instance;
  MockDataService._internal();

  final _random = Random();
  StreamController<SensorData>? _sensorController;
  Timer? _timer;

  // --- Exercises ---
  Future<List<Exercise>> getExercises() async {
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate network
    return [
      const Exercise(
        id: '1',
        title: 'Knee Extension',
        description: 'Slowly extend your leg to a straight position.',
        duration: '5 min',
        iconAsset: 'assets/icons/knee.png',
        repetitions: 10,
      ),
      const Exercise(
        id: '2',
        title: 'Ankle Pumps',
        description: 'Move your foot up and down.',
        duration: '3 min',
        iconAsset: 'assets/icons/ankle.png',
        repetitions: 15,
      ),
      const Exercise(
        id: '3',
        title: 'Hip Abduction',
        description: 'Lift your leg to the side while lying down.',
        duration: '7 min',
        iconAsset: 'assets/icons/hip.png',
        repetitions: 12,
      ),
    ];
  }

  // --- Live Sensor Stream ---
  Stream<SensorData> get sensorStream {
    _sensorController ??= StreamController<SensorData>.broadcast(
      onListen: _startSimulation,
      onCancel: _stopSimulation,
    );
    return _sensorController!.stream;
  }

  void _startSimulation() {
    _timer = Timer.periodic(const Duration(milliseconds: 200), (timer) {
      if (_sensorController != null && !_sensorController!.isClosed) {
        _sensorController!.add(_generateRandomSensorData());
      }
    });
  }

  void _stopSimulation() {
    _timer?.cancel();
    _sensorController?.close();
    _sensorController = null;
  }

  SensorData _generateRandomSensorData() {
    // Simulate a knee extension movement (0 to 90 degrees)
    // We add some noise to make it look real
    double baseAngle =
        45 + 40 * sin(DateTime.now().millisecondsSinceEpoch / 2000);
    double noise = _random.nextDouble() * 5 - 2.5;
    double finalAngle = (baseAngle + noise).clamp(0.0, 120.0);

    double velocity = (20 * cos(DateTime.now().millisecondsSinceEpoch / 2000))
        .abs();
    double stability = 80 + _random.nextDouble() * 20;

    // Determine correctness
    bool isCorrect = stability > 70 && velocity < 15;

    return SensorData(
      angle: finalAngle,
      velocity: velocity,
      stability: stability,
      isCorrect: isCorrect,
      timestamp: DateTime.now(),
    );
  }

  // --- History Data ---
  // Returns a list of daily accuracy averages (0-100) for the last 7 days
  Future<List<Map<String, dynamic>>> getProgressHistory() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return [
      {'day': 'Mon', 'score': 65.0},
      {'day': 'Tue', 'score': 72.0},
      {'day': 'Wed', 'score': 68.0},
      {'day': 'Thu', 'score': 80.0},
      {'day': 'Fri', 'score': 85.0},
      {'day': 'Sat', 'score': 82.0},
      {'day': 'Sun', 'score': 90.0},
    ];
  }

  // --- VOMAS Tasks ---
  Future<List<VomaTask>> getVomaTasks() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return [
      // Shoulder Tasks
      const VomaTask(
        id: 's1',
        title: 'Reaching to a shelf',
        description: 'Reach up to a high shelf to retrieve a light cup.',
        category: VomaCategory.shoulder,
        targetAngle: 100.0,
        targetStability: 75.0,
      ),
      const VomaTask(
        id: 's2',
        title: 'Hanging a towel',
        description: 'Simulate the motion of hanging a towel on a rack.',
        category: VomaCategory.shoulder,
        targetAngle: 90.0,
        targetStability: 80.0,
      ),
      const VomaTask(
        id: 's3',
        title: 'Washing back of neck',
        description: 'Reach behind your head as if washing your neck.',
        category: VomaCategory.shoulder,
        targetAngle: 110.0,
        targetStability: 60.0,
      ),

      // Wrist Tasks
      const VomaTask(
        id: 'w1',
        title: 'Turning a Doorknob',
        description:
            'Simulate turning a doorknob clockwise and counter-clockwise.',
        category: VomaCategory.wrist,
        targetAngle: 45.0, // Rotation
        targetStability: 85.0,
      ),
      const VomaTask(
        id: 'w2',
        title: 'Pouring a pitcher',
        description: 'Simulate lifting and pouring a pitcher of water.',
        category: VomaCategory.wrist,
        targetAngle: 60.0,
        targetStability: 70.0,
      ),

      // Elbow Tasks
      const VomaTask(
        id: 'e1',
        title: 'Hand to Mouth',
        description: 'Bring your hand to your mouth as if eating.',
        category: VomaCategory.elbow,
        targetAngle: 120.0,
        targetStability: 80.0,
      ),
    ];
  }
}
