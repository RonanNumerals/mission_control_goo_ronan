import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  // set counter value
  int _counter = 0;

  // 1. Helper for the Visual Countdown Status (Colors)
  Color _getCounterColor() {
    if (_counter == 0) {
      return Colors.red;
    } else if (_counter >= 1 && _counter <= 50) {
      return Colors.orange;
    } else {
      return Colors.green; // For values > 50
    }
  }

  // 2. Helper for the LIFTOFF Logic (Text)
  String _getDisplayText() {
    if (_counter >= 100) {
      return 'LIFTOFF!';
    }
    return '$_counter';
  }

  // 3. Helper to show the Bonus Popup
  void _showLiftoffDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('🚀 LIFTOFF!'),
          content: const Text('Launch Successful! You have reached maximum fuel.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // This safely dismisses the popup
              },
              child: const Text('Acknowledge'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rocket Launch Controller'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.all(20.0), // Added some breathing room
              child: Text(
                _getDisplayText(), // Uses your new text logic
                style: TextStyle(
                  fontSize: 50.0,
                  color: _getCounterColor(), // Uses your new color logic!
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                // Ensure it absolutely cannot exceed 100
                if (value.toInt() <= 100) {
                  // Trigger popup ONLY if we are transitioning to exactly 100
                  if (_counter < 100 && value.toInt() == 100) {
                    _showLiftoffDialog();
                  }
                  _counter = value.toInt();
                }
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (_counter < 100){
                      _counter += 1;
                      // Trigger popup if this exact click brought us to 100
                      if (_counter == 100) {
                        _showLiftoffDialog();
                      }
                    } else {
                      _counter = 100;
                    }
                  });
                },
                child: const Text('Ignite'),
              ),
              SizedBox(width: 12),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (_counter > 0) {
                    _counter -= 1;
                    } else {
                      _counter = 0;
                    }
                  });
                },
                child: const Text('Decrement'),
              ),
              SizedBox(width: 12),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _counter = 0;
                  });
                },
                child: const Text('Reset'),
              ),
            ],
          )
        ],
      ),
    );
  }
}