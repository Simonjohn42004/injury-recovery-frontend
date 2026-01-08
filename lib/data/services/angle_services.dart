// lib/services/angle_service.dart
// ignore_for_file: avoid_print

import 'dart:async';
import 'package:socket_io_client/socket_io_client.dart' as io;
import '../models/angles.dart';

class AngleService {
  io.Socket? _socket;
  final StreamController<Angles> _angleController =
      StreamController<Angles>.broadcast();
  bool _isConnected = false;
  Angles? _latestAngles; // Cache for synchronous access

  // Public stream for UI to listen
  Stream<Angles> get angleStream => _angleController.stream;

  // Singleton pattern
  static final AngleService _instance = AngleService._internal();
  factory AngleService() => _instance;
  AngleService._internal();

  /// Connect to NestJS Socket.IO server
  Future<void> connect({required String serverUrl}) async {
    if (_socket != null) {
      _socket!.disconnect();
    }

    _socket = io.io(
      serverUrl, // e.g., 'http://10.0.2.2:3000' (emulator) or 'http://192.168.x.x:3000' (device)
      io.OptionBuilder()
          .setTransports(['websocket']) // Force WebSocket
          .setTimeout(10000)
          .disableAutoConnect()
          .build(),
    );

    _socket!.connect();

    _socket!.onConnect((_) {
      _isConnected = true;
      print('✅ Connected to angle server: $serverUrl');
    });

    _socket!.onDisconnect((_) {
      _isConnected = false;
      print('❌ Disconnected from server');
    });

    _socket!.onConnectError((error) {
      print('❌ Connection error: $error');
    });

    _socket!.on('angles-update', (data) {
      try {
        final angles = Angles.fromJson(data as Map<String, dynamic>);
        _angleController.add(angles);
        _latestAngles = angles; // Cache latest for sync access
        print(
          '📐 Received angles: Shoulder:${angles.shoulder.toStringAsFixed(1)}° '
          'Elbow:${angles.elbow.toStringAsFixed(1)}° Wrist:${angles.wrist.toStringAsFixed(1)}°',
        );
      } catch (e) {
        print('❌ Parse error: $e, raw data: $data');
      }
    });
  }

  /// Disconnect and clean up
  void disconnect() {
    _socket?.disconnect();
    _socket?.dispose();
    _isConnected = false;
  }

  bool get isConnected => _isConnected;

  /// Get latest angles synchronously (cached, null if none received)
  Angles? get latestAngles => _latestAngles;

  /// Check if any angles have been received
  bool get hasAngles => _latestAngles != null;

  void dispose() {
    disconnect();
    _angleController.close();
  }
}
