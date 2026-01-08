import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injury_recovery_app/bloc/angle_event.dart';
import 'package:injury_recovery_app/bloc/angle_state.dart';
import 'package:injury_recovery_app/data/models/angles.dart';
import 'package:injury_recovery_app/data/models/vomas_tasks.dart';
import 'package:injury_recovery_app/data/services/angle_services.dart';

class AngleBloc extends Bloc<AngleEvent, AngleState> {
  final AngleService _angleService;

  AngleBloc(this._angleService) : super(const AngleState()) {
    on<ConnectRequested>(_onConnectRequested);
    on<DisconnectRequested>(_onDisconnectRequested);
    on<AnglesReceived>(_onAnglesReceived);
    on<TaskSelected>(_onTaskSelected);

    // Listen to service stream
    _angleService.angleStream.listen((angles) {
      add(AnglesReceived(angles));
    });
  }

  Future<void> _onConnectRequested(
    ConnectRequested event,
    Emitter<AngleState> emit,
  ) async {
    emit(state.copyWith(isConnecting: true));
    try {
      await _angleService.connect(serverUrl: event.serverUrl);
      emit(
        state.copyWith(
          connectionStatus: ConnectionStatus.connected,
          isConnecting: false,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          connectionStatus: ConnectionStatus.error,
          connectionError: e.toString(),
          isConnecting: false,
        ),
      );
    }
  }

  Future<void> _onDisconnectRequested(
    DisconnectRequested event,
    Emitter<AngleState> emit,
  ) async {
    _angleService.disconnect();
    emit(
      state.copyWith(
        connectionStatus: ConnectionStatus.disconnected,
        connectionError: null,
      ),
    );
  }

  void _onAnglesReceived(AnglesReceived event, Emitter<AngleState> emit) {
    final currentAngles = event.angles;
    final isCorrect = _validateAngles(currentAngles);

    emit(
      state.copyWith(
        latestAngles: currentAngles,
        isCorrect: isCorrect,
        timestamp: DateTime.now(),
      ),
    );
  }

  void _onTaskSelected(TaskSelected event, Emitter<AngleState> emit) {
    emit(state.copyWith(selectedTask: event.task));
  }

  bool _validateAngles(Angles angles) {
    final task = state.selectedTask;
    if (task == null) return false;
    return task.isCorrect(angles);
  }

  @override
  Future<void> close() {
    _angleService.dispose();
    return super.close();
  }
}
