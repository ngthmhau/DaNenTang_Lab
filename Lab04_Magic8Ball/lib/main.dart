import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MagicBallApp());
}

class MagicBallApp extends StatelessWidget {
  const MagicBallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magic 8 Ball',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF086F83),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF087F8C),
      ),
      home: const MagicBallPage(),
    );
  }
}

class MagicBallPage extends StatefulWidget {
  const MagicBallPage({super.key});

  @override
  State<MagicBallPage> createState() => _MagicBallPageState();
}

class _MagicBallPageState extends State<MagicBallPage> {
  final Random _random = Random();
  int _answer = 1;

  void _askBall() {
    setState(() {
      _answer = _random.nextInt(5) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magic 8 Ball'),
        centerTitle: true,
        backgroundColor: const Color(0xFF075B69),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 28),
              const Text(
                'HỎI QUẢ CẦU ĐIỀU GÌ ĐÓ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFD5F5F3),
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2.5,
                ),
              ),
              const Spacer(),
              Expanded(
                flex: 6,
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: TextButton(
                      onPressed: _askBall,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        shape: const CircleBorder(),
                      ),
                      child: Image.asset(
                        'images/ball$_answer.png',
                        fit: BoxFit.contain,
                        semanticLabel: 'Câu trả lời quả cầu số $_answer',
                      ),
                    ),
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 58,
                child: FilledButton.icon(
                  onPressed: _askBall,
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text(
                    'NHẬN CÂU TRẢ LỜI',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFFFD166),
                    foregroundColor: const Color(0xFF073B4C),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

