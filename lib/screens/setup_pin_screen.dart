import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/numeric_keypad.dart';
import '../widgets/pin_dots.dart';
import 'app_selection_screen.dart';

class SetupPinScreen extends StatefulWidget {
  const SetupPinScreen({super.key});

  @override
  State<SetupPinScreen> createState() => _SetupPinScreenState();
}

class _SetupPinScreenState extends State<SetupPinScreen> {
  String _enteredPin = '';
  String _confirmPin = '';
  bool _isConfirming = false;

  void _onKeyPress(String value) {
    if (_enteredPin.length < 4) {
      setState(() {
        _enteredPin += value;
      });
      if (_enteredPin.length == 4) {
        if (_isConfirming) {
          _verifyPin();
        } else {
          setState(() {
            _confirmPin = _enteredPin;
            _enteredPin = '';
            _isConfirming = true;
          });
        }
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

  Future<void> _verifyPin() async {
    if (_enteredPin == _confirmPin) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_pin', _confirmPin);
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AppSelectionScreen()),
      );
    } else {
      setState(() {
        _enteredPin = '';
        _confirmPin = '';
        _isConfirming = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('PINs do not match. Try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Setup Secure PIN')),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _isConfirming ? 'Confirm your PIN' : 'Enter a 4-digit PIN',
              style: const TextStyle(fontSize: 20),
            ),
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
