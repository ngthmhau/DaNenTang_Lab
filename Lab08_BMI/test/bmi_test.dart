import 'package:flutter_test/flutter_test.dart';
import 'package:lab08_bmi/calculator_brain.dart';

void main() {
  test('BMI formula and classification boundaries', () {
    expect(CalculatorBrain(height: 200, weight: 74).bmi, 18.5);
    expect(CalculatorBrain(height: 200, weight: 73).category, 'Underweight');
    expect(CalculatorBrain(height: 200, weight: 74).category, 'Normal');
    expect(CalculatorBrain(height: 200, weight: 99).category, 'Normal');
    expect(CalculatorBrain(height: 200, weight: 100).category, 'Overweight');
  });
}
