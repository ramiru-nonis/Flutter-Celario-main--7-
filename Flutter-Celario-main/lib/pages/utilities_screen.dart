import 'dart:async';
import 'package:flutter/material.dart';
import 'package:battery_plus/battery_plus.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:sensors_plus/sensors_plus.dart';

class UtilitiesScreen extends StatefulWidget {
  const UtilitiesScreen({super.key});

  @override
  State<UtilitiesScreen> createState() => _UtilitiesScreenState();
}

class _UtilitiesScreenState extends State<UtilitiesScreen> {
  // Battery
  final Battery _battery = Battery();
  int _batteryLevel = 0;
  BatteryState _batteryState = BatteryState.unknown;
  late StreamSubscription<BatteryState> _batteryStateSubscription;

  // Connectivity
  List<ConnectivityResult> _connectionStatus = [ConnectivityResult.none];
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;

  // Sensors
  List<double>? _accelerometerValues;
  late StreamSubscription<AccelerometerEvent> _accelerometerSubscription;

  @override
  void initState() {
    super.initState();
    _initBattery();
    _initConnectivity();
    _initSensors();
  }

  void _initBattery() {
    _battery.batteryLevel.then((level) {
      if (mounted) setState(() => _batteryLevel = level);
    });

    _batteryStateSubscription =
        _battery.onBatteryStateChanged.listen((BatteryState state) {
      if (mounted) setState(() => _batteryState = state);
    });
  }

  Future<void> _initConnectivity() async {
    late List<ConnectivityResult> result;
    try {
      result = await _connectivity.checkConnectivity();
    } catch (e) {
      debugPrint('Couldn\'t check connectivity status: $e');
      return;
    }

    if (!mounted) {
      return Future.value(null);
    }

    return _updateConnectionStatus(result);
  }

  void _initSensors() {
    _accelerometerSubscription =
        accelerometerEventStream().listen((AccelerometerEvent event) {
      if (mounted) {
        setState(() {
          _accelerometerValues = <double>[event.x, event.y, event.z];
        });
      }
    });

    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  Future<void> _updateConnectionStatus(List<ConnectivityResult> result) async {
    setState(() {
      _connectionStatus = result;
    });
  }

  @override
  void dispose() {
    _batteryStateSubscription.cancel();
    _connectivitySubscription.cancel();
    _accelerometerSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Device Utilities")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildBatteryCard(),
            const SizedBox(height: 16),
            _buildConnectivityCard(),
            const SizedBox(height: 16),
            _buildSensorCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildBatteryCard() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              "Battery Status",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Icon(
              _batteryState == BatteryState.charging
                  ? Icons.battery_charging_full
                  : Icons.battery_full,
              size: 48,
              color: Colors.green,
            ),
            const SizedBox(height: 10),
            Text("Level: $_batteryLevel%"),
            Text("State: $_batteryState"),
          ],
        ),
      ),
    );
  }

  Widget _buildConnectivityCard() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              "Connectivity",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Icon(
              _connectionStatus.contains(ConnectivityResult.none)
                  ? Icons.signal_wifi_off
                  : Icons.wifi,
              size: 48,
              color: Colors.blue,
            ),
            const SizedBox(height: 10),
            Text("Status: ${_connectionStatus.toString()}"),
          ],
        ),
      ),
    );
  }

  Widget _buildSensorCard() {
    final x = _accelerometerValues?[0].toStringAsFixed(2) ?? "0.00";
    final y = _accelerometerValues?[1].toStringAsFixed(2) ?? "0.00";
    final z = _accelerometerValues?[2].toStringAsFixed(2) ?? "0.00";

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              "Accelerometer",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Icon(Icons.screen_rotation, size: 48, color: Colors.orange),
            const SizedBox(height: 10),
            Text("X: $x"),
            Text("Y: $y"),
            Text("Z: $z"),
          ],
        ),
      ),
    );
  }
}
