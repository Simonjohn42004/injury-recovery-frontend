import 'package:injury_recovery_app/data/models/angles.dart';
import 'package:injury_recovery_app/data/models/vomas_task.dart';

abstract class AngleEvent {}

class ConnectRequested implements AngleEvent {
  final String serverUrl;
  ConnectRequested(this.serverUrl);
}

class DisconnectRequested implements AngleEvent {}

class AnglesReceived implements AngleEvent {
  final Angles angles;
  AnglesReceived(this.angles);
}

class TaskSelected implements AngleEvent {
  final VomasTask task;
  TaskSelected(this.task);
}
