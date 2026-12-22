

import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  String result = '';

  void calculate(String operation) {
    double n1 = double.tryParse(num1Controller.text) ?? 0;
    double n2 = double.tryParse(num2Controller.text) ?? 0;

    double answer = 0;

    switch (operation) {
      case '+':
        answer = n1 + n2;
        break;
      case '-':
        answer = n1 - n2;
        break;
      case '*':
        answer = n1 * n2;
        break;
      case '/':
        if (n2 == 0) {
          setState(() {
            result = 'Cannot divide by zero';
          });
          return;
        }
        answer = n1 / n2;
        break;
    }

    setState(() {
      result = 'Result: $answer';
    });
  }

  @override
  void dispose() {
    num1Controller.dispose();
    num2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Arithmetic'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: num1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter first number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: num2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter second number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => calculate('+'),
                  child: const Text('Addition (+)'),
                ),
                ElevatedButton(
                  onPressed: () => calculate('-'),
                  child: const Text('Subtraction (-)'),
                ),
                ElevatedButton(
                  onPressed: () => calculate('*'),
                  child: const Text('Multiplication (*)'),
                ),
                ElevatedButton(
                  onPressed: () => calculate('/'),
                  child: const Text('Division (/)'),
                ),
              ],
            ),
            const SizedBox(height: 25),
            Text(
              result,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
