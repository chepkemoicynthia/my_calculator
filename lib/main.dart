import 'package:flutter/material.dart';
 
void main() {
  runApp(const MyApp());
}
 
// MAIN APPLICATION
class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Calculator',
 
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF101827),
      ),
 
      home: const CalculatorScreen(),
    );
  }
}
 
// CALCULATOR SCREEN
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});
 
  @override
  State<CalculatorScreen> createState() =>
      _CalculatorScreenState();
}
 
class _CalculatorScreenState extends State<CalculatorScreen> {
 
  // VARIABLES
  String display = "0";
 
  double? firstNumber;
 
  String? operation;
 
  bool startNewNumber = true;
 
  // FUNCTION 1: ENTER NUMBERS
  void enterNumber(String number) {
    setState(() {
 
      if (startNewNumber) {
        display = number;
        startNewNumber = false;
      } else {
        display = display == "0"
            ? number
            : display + number;
      }
 
    });
  }
 
  // FUNCTION 2: CLEAR CALCULATOR
  void clearCalculator() {
    setState(() {
      display = "0";
      firstNumber = null;
      operation = null;
      startNewNumber = true;
    });
  }
 
  // FUNCTION 3: SELECT OPERATION
  void selectOperation(String selectedOperation) {
 
    firstNumber = double.tryParse(display);
 
    if (firstNumber == null) return;
 
    operation = selectedOperation;
 
    startNewNumber = true;
  }
 
  // FUNCTION 4: CALCULATE ANSWER
  void calculateAnswer() {
 
    double? secondNumber = double.tryParse(display);
 
    if (firstNumber == null ||
        secondNumber == null ||
        operation == null) {
      return;
    }
 
    double result = 0;
 
    switch (operation) {
 
      case "+":
        result = firstNumber! + secondNumber;
        break;
 
      case "-":
        result = firstNumber! - secondNumber;
        break;
 
      case "*":
        result = firstNumber! * secondNumber;
        break;
 
      case "/":
        if (secondNumber == 0) {
          setState(() {
            display = "Cannot divide by 0";
            firstNumber = null;
            operation = null;
            startNewNumber = true;
          });
          return;
        }
 
        result = firstNumber! / secondNumber;
        break;
    }
 
    setState(() {
 
      // Remove unnecessary decimal zeros
      if (result % 1 == 0) {
        display = result.toInt().toString();
      } else {
        display = result.toStringAsFixed(2);
      }
 
      firstNumber = null;
      operation = null;
      startNewNumber = true;
 
    });
  }
 
  // FUNCTION 5: CREATE A BUTTON
  Widget buildButton(
    String text, {
    Color color = const Color(0xFF28374C),
    required VoidCallback onTap,
  }) {
 
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
 
        child: SizedBox(
          height: 65,
          child: ElevatedButton(
            onPressed: onTap,
 
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
 
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
 
  // BUILD THE CALCULATOR SCREEN
  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
 
      appBar: AppBar(
        backgroundColor: const Color(0xFF101827),
        foregroundColor: Colors.white,
        title: const Text(
          "MY CALCULATOR",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
 
      body: SafeArea(
        child: Column(
          children: [
 
            // DISPLAY AREA
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.all(15),
                padding: const EdgeInsets.all(20),
 
                decoration: BoxDecoration(
                  color: const Color(0xFF1D293B),
                  borderRadius: BorderRadius.circular(20),
                ),
 
                alignment: Alignment.centerRight,
 
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    display,
                    style: const TextStyle(
                      fontSize: 55,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
 
            // BUTTON ROWS
            Expanded(
              flex: 3,
              child: Column(
                children: [
 
                  Row(
                    children: [
 
                      buildButton(
                        "7",
                        onTap: () => enterNumber("7"),
                      ),
 
                      buildButton(
                        "8",
                        onTap: () => enterNumber("8"),
                      ),
 
                      buildButton(
                        "9",
                        onTap: () => enterNumber("9"),
                      ),
 
                      buildButton(
                        "/",
                        color: Colors.deepPurple,
                        onTap: () => selectOperation("/"),
                      ),
 
                    ],
                  ),
 
                  Row(
                    children: [
 
                      buildButton(
                        "4",
                        onTap: () => enterNumber("4"),
                      ),
 
                      buildButton(
                        "5",
                        onTap: () => enterNumber("5"),
                      ),
 
                      buildButton(
                        "6",
                        onTap: () => enterNumber("6"),
                      ),
 
                      buildButton(
                        "*",
                        color: Colors.deepPurple,
                        onTap: () => selectOperation("*"),
                      ),
 
                    ],
                  ),
 
                  Row(
                    children: [
 
                      buildButton(
                        "1",
                        onTap: () => enterNumber("1"),
                      ),
 
                      buildButton(
                        "2",
                        onTap: () => enterNumber("2"),
                      ),
 
                      buildButton(
                        "3",
                        onTap: () => enterNumber("3"),
                      ),
 
                      buildButton(
                        "-",
                        color: Colors.deepPurple,
                        onTap: () => selectOperation("-"),
                      ),
 
                    ],
                  ),
 
                  Row(
                    children: [
 
                      buildButton(
                        "C",
                        color: Colors.red,
                        onTap: clearCalculator,
                      ),
 
                      buildButton(
                        "0",
                        onTap: () => enterNumber("0"),
                      ),
 
                      buildButton(
                        "=",
                        color: Colors.green,
                        onTap: calculateAnswer,
                      ),
 
                      buildButton(
                        "+",
                        color: Colors.deepPurple,
                        onTap: () => selectOperation("+"),
                      ),
 
                    ],
                  ),
 
                ],
              ),
            ),
 
            const SizedBox(height: 15),
 
            const Text(
              "Created by Flutter Kids!",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
 
            const SizedBox(height: 15),
 
          ],
        ),
      ),
    );
  }
}