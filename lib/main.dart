import 'package:flutter/material.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mobile Calculator',
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _output = '0';
  String _input = '';
  String _operator = '';
  double? _num1;

  void _buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'C') {
        _output = '0';
        _input = '';
        _operator = '';
        _num1 = null;
      } else if (buttonText == '+' || buttonText == '-' || buttonText == '*' || buttonText == '/') {
        if (_input.isNotEmpty) {
          _num1 = double.tryParse(_input);
          _operator = buttonText;
          _input = '';
        }
      } else if (buttonText == '=') {
        if (_num1 != null && _operator.isNotEmpty && _input.isNotEmpty) {
          double num2 = double.tryParse(_input) ?? 0;
          double result = 0;
          switch (_operator) {
            case '+':
              result = _num1! + num2;
              break;
            case '-':
              result = _num1! - num2;
              break;
            case '*':
              result = _num1! * num2;
              break;
            case '/':
              if (num2 == 0) {
                _output = 'Error';
                _input = '';
                _operator = '';
                _num1 = null;
                return;
              }
              result = _num1! / num2;
              break;
          }
          _output = result.toString();
          _input = _output;
          _operator = '';
          _num1 = null;
        }
      } else {
        // Numbers or decimal point
        _input += buttonText;
        _output = _input;
      }
    });
  }

  Widget _buildButton(String text, {Color? color}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: () => _buttonPressed(text),
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(22),
            backgroundColor: color ?? Colors.grey[800],
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Text(
            text,
            style: TextStyle(fontSize: 28, color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Display
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              alignment: Alignment.centerRight,
              child: Text(
                _output,
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                maxLines: 1,
              ),
            ),
            SizedBox(height: 20),

            // Buttons
            Column(
              children: [
                Row(
                  children: [
                    _buildButton('C', color: Colors.redAccent),
                    _buildButton(''),
                    _buildButton(''),
                    _buildButton('/', color: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    _buildButton('7'),
                    _buildButton('8'),
                    _buildButton('9'),
                    _buildButton('*', color: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    _buildButton('4'),
                    _buildButton('5'),
                    _buildButton('6'),
                    _buildButton('-', color: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    _buildButton('1'),
                    _buildButton('2'),
                    _buildButton('3'),
                    _buildButton('+', color: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    _buildButton('0'),
                    _buildButton('.'),
                    _buildButton('=',
                        color: Colors.deepOrangeAccent),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
