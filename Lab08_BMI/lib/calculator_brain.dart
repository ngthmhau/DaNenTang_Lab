import 'dart:math';

class CalculatorBrain {
  CalculatorBrain({required this.height, required this.weight});
  final int height;
  final int weight;
  double get bmi => weight / pow(height / 100, 2);
  String get category => bmi >= 25
      ? 'Overweight'
      : bmi >= 18.5
      ? 'Normal'
      : 'Underweight';
  String get advice => bmi >= 25
      ? 'BMI cao hơn khoảng tham khảo. Hãy duy trì vận động và chế độ ăn cân đối.'
      : bmi >= 18.5
      ? 'BMI nằm trong khoảng tham khảo. Hãy duy trì thói quen lành mạnh.'
      : 'BMI thấp hơn khoảng tham khảo. Hãy chú ý dinh dưỡng và sức khỏe.';
}
