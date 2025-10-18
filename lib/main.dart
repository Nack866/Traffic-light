import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
void main() {
  runApp(const MyApp());
}

enum LightState {
  red,
  yellow,
  green,
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Light Animation',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const TrafficLightScreen(),
    );
  }
}

class TrafficLightScreen extends StatefulWidget {
  const TrafficLightScreen({super.key});

  @override
  State<TrafficLightScreen> createState() => _TrafficLightScreenState();
}

class _TrafficLightScreenState extends State<TrafficLightScreen> {
  LightState _currentState = LightState.red;
  static const Duration _animationDuration = Duration(milliseconds: 500);

  double get _redOpacity => _currentState == LightState.red ? 1.0 : 0.3;
  double get _yellowOpacity => _currentState == LightState.yellow ? 1.0 : 0.3;
  double get _greenOpacity => _currentState == LightState.green ? 1.0 : 0.3;

  void _changeLightState() {
    setState(() {
      switch (_currentState) {
        case LightState.red:
          _currentState = LightState.yellow;
          break;
        case LightState.yellow:
          _currentState = LightState.green;
          break;
        case LightState.green:
          _currentState = LightState.red;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Traffic Light Animation'),
        backgroundColor: Colors.black87,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: Column(
                children: <Widget>[
                  _buildLightCircle(Colors.red, _redOpacity),
                  const SizedBox(height: 16.0),
                  _buildLightCircle(Colors.yellow, _yellowOpacity),
                  const SizedBox(height: 16.0),
                  _buildLightCircle(Colors.green, _greenOpacity),
                ],
              ),
            ),
            const SizedBox(height: 40.0),
            ElevatedButton(
              onPressed: _changeLightState,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                backgroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'เปลี่ยนไฟ',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLightCircle(Color color, double opacity) {
    return AnimatedOpacity(
      opacity: opacity,
      duration: _animationDuration,
      child: Container(
        width: 80.0,
        height: 80.0,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            if (opacity == 1.0)
              BoxShadow(
                color: color.withOpacity(0.8),
                blurRadius: 15.0,
                spreadRadius: 5.0,
              ),
          ],
        ),
      ),
    );
  }
}