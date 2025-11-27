import '../models/macros.dart';

class Calculator {
  /// - maintenance calories = weight * 30
  /// - increase -> +300, decrease -> -300
  /// - protein = 2.0 * weight (g)
  /// - fat = 1.0 * weight (g)
  /// - carbs = remaining calories / 4
  /// - water = weight * 35 (ml)
  static Macros calculate({required double weight, required String goal}) {
    double baseCalories = weight * 30.0;

    if (goal == 'increase') baseCalories += 300.0;
    if (goal == 'decrease') baseCalories -= 300.0;

    if (baseCalories < 1000) baseCalories = 1000;

    final double protein = 2.0 * weight;
    final double fat = 1.0 * weight;

    final double calFromProtein = protein * 4.0;
    final double calFromFat = fat * 9.0;

    double carbsCalories = baseCalories - (calFromProtein + calFromFat);
    if (carbsCalories < 0) carbsCalories = 0;
    final double carbs = carbsCalories / 4.0;

    final double water = weight * 35.0;

    return Macros(
      calories: baseCalories.round(),
      protein: protein.round(),
      fat: fat.round(),
      carbs: carbs.round(),
      waterMl: water.round(),
    );
  }
}