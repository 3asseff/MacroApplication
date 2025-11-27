import 'package:flutter/material.dart';
import '../models/macros.dart';

class ResultCard extends StatelessWidget {
  final Macros macros;
  const ResultCard({Key? key, required this.macros}) : super(key: key);

  Widget _row(String name, String value) => Padding(
    padding: EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [Text(name), Text(value, style: TextStyle(fontWeight: FontWeight.bold))],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text('Results', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          _row('Calories', '${macros.calories} kcal'),
          _row('Protein', '${macros.protein} g'),
          _row('Fat', '${macros.fat} g'),
          _row('Carbs', '${macros.carbs} g'),
          _row('Water', '${macros.waterMl} ml'),
        ]),
      ),
    );
  }
}