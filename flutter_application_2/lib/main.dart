import 'package:flutter/material.dart';

void main() => runApp(KalkulatorApp());

class KalkulatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: KalkulatorSederhana(),
    );
  }
}

class KalkulatorSederhana extends StatefulWidget {
  @override
  _KalkulatorSederhanaState createState() => _KalkulatorSederhanaState();
}

class _KalkulatorSederhanaState extends State<KalkulatorSederhana> {
  String _output = "0";
  String _input = "";
  double num1 = 0.0;
  double num2 = 0.0;
  String operand = "";

  buttonPressed(String buttonText) {
    if (buttonText == "C") {
      _input = "";
      num1 = 0.0;
      num2 = 0.0;
      operand = "";
      _output = "0";
    } else if (buttonText == "+" || buttonText == "-" || buttonText == "×" || buttonText == "÷") {
      num1 = double.parse(_output);
      operand = buttonText;
      _input = "";
    } else if (buttonText == ".") {
      if (_input.contains(".")) {
        return;
      } else {
        _input = _input + buttonText;
      }
    } else if (buttonText == "=") {
      num2 = double.parse(_output);

      if (operand == "+") {
        _input = (num1 + num2).toString();
      }
      if (operand == "-") {
        _input = (num1 - num2).toString();
      }
      if (operand == "×") {
        _input = (num1 * num2).toString();
      }
      if (operand == "÷") {
        _input = (num1 / num2).toString();
      }

      num1 = 0.0;
      num2 = 0.0;
      operand = "";
    } else {
      _input = _input + buttonText;
    }

    setState(() {
      _output = double.parse(_input).toStringAsFixed(2).replaceAll(RegExp(r"([.]*0+)(?!.*\d)"), "");
    });
  }

  Widget buildButton(String buttonText, Color buttonColor) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(24.0),
            backgroundColor: buttonColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          ),
          child: Text(
            buttonText,
            style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          onPressed: () => buttonPressed(buttonText),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(title: Text("Kalkulator Simpel"), backgroundColor: Colors.transparent),
      body: Column(
        children: <Widget>[
          Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.symmetric(vertical: 48, horizontal: 12),
            child: Text(
              _output,
              style: TextStyle(fontSize: 60.0, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          Expanded(child: Divider()),
          Column(
            children: [
              Row(children: [buildButton("7", Colors.grey[850]!), buildButton("8", Colors.grey[850]!), buildButton("9", Colors.grey[850]!), buildButton("÷", Colors.orange)]),
              Row(children: [buildButton("4", Colors.grey[850]!), buildButton("5", Colors.grey[850]!), buildButton("6", Colors.grey[850]!), buildButton("×", Colors.orange)]),
              Row(children: [buildButton("1", Colors.grey[850]!), buildButton("2", Colors.grey[850]!), buildButton("3", Colors.grey[850]!), buildButton("-", Colors.orange)]),
              Row(children: [buildButton(".", Colors.grey[850]!), buildButton("0", Colors.grey[850]!), buildButton("C", Colors.redAccent), buildButton("+", Colors.orange)]),
              Row(children: [buildButton("=", Colors.green)]),
            ],
          )
        ],
      ),
    );
  }
}