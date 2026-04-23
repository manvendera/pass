import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/numeric_keypad.dart';
import '../widgets/pin_dots.dart';

class LockScreen extends StatefulWidget {
  final String appPackage;
  const LockScreen({super.key, required this.appPackage});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  String _enteredPin = '';
  String _correctPin = '';

  @override
  void initState() {
    super.initState();
    _loadPin();
  }

  Future<void> _loadPin() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _correctPin = prefs.getString('user_pin') ?? '1234';
    });
  }

  void _onKeyPress(String value) {
    if (_enteredPin.length < 4) {
      setState(() {
        _enteredPin += value;
      });
      if (_enteredPin.length == 4) {
        _verifyPin();
      }
    }
  }

  void _onBackspace() {
    if (_enteredPin.isNotEmpty) {
      setState(() {
        _enteredPin = _enteredPin.substring(0, _enteredPin.length - 1);
      });
    }
  }

  void _verifyPin() {
    if (_enteredPin == _correctPin) {
      // Close overlay and return to locked app
      // Assuming native channel closes the activity
      // SystemNavigator.pop();
    } else {
      setState(() {
        _enteredPin = '';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Incorrect PIN')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock, size: 80, color: Colors.tealAccent),
            const SizedBox(height: 20),
            Text('App Locked: ${widget.appPackage}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 40),
            PinDots(pinLength: _enteredPin.length, maxLength: 4),
            const SizedBox(height: 60),
            NumericKeypad(
              onKeyPress: _onKeyPress,
              onBackspace: _onBackspace,
            ),
          ],
        ),
      ),
    );
  }
}
