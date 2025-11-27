import 'package:flutter/material.dart';
import '../models/macros.dart';
import '../utils/calculator.dart';
import '../widgets/result_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>{
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();


  String _goal = 'increase';
  Macros? _result;

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(seconds: 2)),
    );
  }

  void _calculate() {
    final wText = _weightController.text.trim();
    final hText = _heightController.text.trim();

if (hText.isEmpty) {
      _showSnack('Please enter your height (cm).');
      return;
    }
final height = double.tryParse(hText);
    if (height == null || height <= 0) {
      _showSnack('Enter a valid height(cm)');
      return;
    }

    if (wText.isEmpty) {
      _showSnack('Please enter your weight (kg).');
      return;
    }

    final weight = double.tryParse(wText);
    if (weight == null || weight <= 0) {
      _showSnack('Enter a valid weight (kg).');
      return;
    }

    final Macros res = Calculator.calculate(weight: weight, goal: _goal);
    setState(() => _result = res);
  }

  Widget build(BuildContext context) {

    const double gap = 12;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Macro Calculator'),
        centerTitle: true,
        elevation: 1,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: gap),

              Center(
                child: SizedBox(
                  width: 210,
                  child: TextField(
                    controller: _heightController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.height),
                      labelText: 'Height (cm)',
                    ),
                  ),
                ),
              ),
              const SizedBox(height: gap),


              Center(
                child: SizedBox(
                  width: 210,
                  child: TextField(
                    controller: _weightController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.monitor_weight),
                      labelText: 'Weight (kg)',
                    ),
                  ),
                ),
              ),

              const SizedBox(height: gap),

              Text('whats your Goal', style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => setState(() => _goal = 'decrease'),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: _goal == 'decrease' ? theme.colorScheme.primary.withOpacity(0.1) : null,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text(
                        'Decrease',
                        style: TextStyle(
                          color: _goal == 'decrease' ? theme.colorScheme.primary : null,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => setState(() => _goal = 'increase'),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: _goal == 'increase' ? theme.colorScheme.primary.withOpacity(0.1): null,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text(
                        'Increase',
                        style: TextStyle(
                          color: _goal == 'increase' ? theme.colorScheme.primary : null,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: gap * 1.5),
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: _calculate,
                  style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                  child: const Text('Calculate', style: TextStyle(fontSize: 16)),
                ),
              ),

              const SizedBox(height: gap * 1.5),


              if (_result != null) ...[
                const Text('Results', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ResultCard(macros: _result!),
              ]
            ],
          ),
        ),
      ),
    );
  }
}