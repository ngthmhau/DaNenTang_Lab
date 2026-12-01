import 'package:flutter/material.dart';

import 'calculator_brain.dart';
import 'components.dart';

class BmiApp extends StatelessWidget {
  const BmiApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'BMI Calculator',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.pink,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: const Color(0xFF111323),
    ),
    home: const InputPage(),
  );
}

class InputPage extends StatefulWidget {
  const InputPage({super.key});
  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  String _gender = 'Male';
  double _height = 170;
  int _weight = 60;
  int _age = 20;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('BMI Calculator'), centerTitle: true),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 650),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: ['Male', 'Female']
                    .map(
                      (gender) => Expanded(
                        child: ReusableCard(
                          selected: _gender == gender,
                          onTap: () => setState(() => _gender = gender),
                          child: Column(
                            children: [
                              Icon(
                                gender == 'Male' ? Icons.male : Icons.female,
                                size: 58,
                              ),
                              Text(gender),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              ReusableCard(
                child: Column(
                  children: [
                    const Text('CHIỀU CAO'),
                    Text(
                      '${_height.round()} cm',
                      style: const TextStyle(fontSize: 36),
                    ),
                    Slider(
                      value: _height,
                      min: 120,
                      max: 220,
                      divisions: 100,
                      label: '${_height.round()} cm',
                      onChanged: (value) => setState(() => _height = value),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: _number(
                      'CÂN NẶNG (kg)',
                      _weight,
                      () => setState(() {
                        if (_weight > 1) _weight--;
                      }),
                      () => setState(() {
                        if (_weight < 300) _weight++;
                      }),
                    ),
                  ),
                  Expanded(
                    child: _number(
                      'TUỔI',
                      _age,
                      () => setState(() {
                        if (_age > 1) _age--;
                      }),
                      () => setState(() {
                        if (_age < 120) _age++;
                      }),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              BottomButton(
                text: 'CALCULATE',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => ResultsPage(
                      calculator: CalculatorBrain(
                        height: _height.round(),
                        weight: _weight,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
  Widget _number(
    String label,
    int value,
    VoidCallback minus,
    VoidCallback plus,
  ) => ReusableCard(
    child: Column(
      children: [
        Text(label, textAlign: TextAlign.center),
        Text('$value', style: const TextStyle(fontSize: 38)),
        Wrap(
          spacing: 8,
          children: [
            RoundIconButton(
              icon: Icons.remove,
              onPressed: minus,
              label: 'Giảm $label',
            ),
            RoundIconButton(
              icon: Icons.add,
              onPressed: plus,
              label: 'Tăng $label',
            ),
          ],
        ),
      ],
    ),
  );
}

class ResultsPage extends StatelessWidget {
  const ResultsPage({super.key, required this.calculator});
  final CalculatorBrain calculator;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Kết quả BMI')),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 650),
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.all(24),
            children: [
              ReusableCard(
                child: Column(
                  children: [
                    Text(
                      calculator.category,
                      style: const TextStyle(
                        fontSize: 26,
                        color: Colors.greenAccent,
                      ),
                    ),
                    Text(
                      calculator.bmi.toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 80,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text('Khoảng tham khảo: 18.5 – 24.9'),
                    const SizedBox(height: 24),
                    Text(
                      calculator.advice,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Bài thực hành dùng phân loại BMI người lớn; tuổi và giới tính không tham gia công thức.',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              BottomButton(
                text: 'RE-CALCULATE',
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
