import 'package:injury_recovery_app/data/models/angles.dart';
import 'package:injury_recovery_app/data/models/vomas_task.dart';

enum ConnectionStatus { initial, connecting, connected, disconnected, error }

class AngleState {
  final ConnectionStatus connectionStatus;
  final bool isConnecting;
  final String? connectionError;
  final Angles? latestAngles;
  final bool isCorrect;
  final VomasTask? selectedTask;
  final DateTime? timestamp;

  const AngleState({
    this.connectionStatus = ConnectionStatus.initial,
    this.isConnecting = false,
    this.connectionError,
    this.latestAngles,
    this.isCorrect = false,
    this.selectedTask,
    this.timestamp,
  });

  AngleState copyWith({
    ConnectionStatus? connectionStatus,
    bool? isConnecting,
    String? connectionError,
    Angles? latestAngles,
    bool? isCorrect,
    VomasTask? selectedTask,
    DateTime? timestamp,
  }) {
    return AngleState(
      connectionStatus: connectionStatus ?? this.connectionStatus,
      isConnecting: isConnecting ?? this.isConnecting,
      connectionError: connectionError ?? this.connectionError,
      latestAngles: latestAngles ?? this.latestAngles,
      isCorrect: isCorrect ?? this.isCorrect,
      selectedTask: selectedTask ?? this.selectedTask,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  bool get hasAngles => latestAngles != null;
  bool get isReady =>
      connectionStatus == ConnectionStatus.connected && hasAngles;
}
