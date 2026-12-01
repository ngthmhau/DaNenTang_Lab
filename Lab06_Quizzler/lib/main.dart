import 'package:flutter/material.dart';

import 'question.dart';

void main() => runApp(const QuizzlerApp());

class QuizzlerApp extends StatelessWidget {
  const QuizzlerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quizzler',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9C80F6),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF181625),
      ),
      home: const QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  static const questions = [
    Question('Flutter được phát triển bởi Google.', true),
    Question('Trong Dart, List chỉ lưu được một phần tử.', false),
    Question(
      'StatefulWidget dùng được cho giao diện có trạng thái thay đổi.',
      true,
    ),
    Question('setState() yêu cầu Flutter dựng lại giao diện.', true),
    Question('Image.asset tải ảnh trực tiếp từ Internet.', false),
    Question('Column xếp các widget con theo chiều dọc.', true),
    Question('pubspec.yaml có thể khai báo tài nguyên của ứng dụng.', true),
  ];

  int _index = 0;
  final List<bool> _scoreKeeper = [];
  bool _finishing = false;

  Future<void> _answer(bool selected) async {
    if (_finishing) return;
    final isLast = _index == questions.length - 1;
    setState(() {
      _scoreKeeper.add(selected == questions[_index].answer);
      if (isLast) {
        _finishing = true;
      } else {
        _index++;
      }
    });

    if (isLast) {
      final correct = _scoreKeeper.where((result) => result).length;
      // Cho người dùng xem kết quả cuối trước khi xóa điểm và bắt đầu lại.
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Hoàn thành!'),
          content: Text('Bạn trả lời đúng $correct/${questions.length} câu.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('BẮT ĐẦU LẠI'),
            ),
          ],
        ),
      );
      if (!mounted) return;
      setState(() {
        _index = 0;
        _scoreKeeper.clear();
        _finishing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final correct = _scoreKeeper.where((result) => result).length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quizzler'),
        centerTitle: true,
        backgroundColor: const Color(0xFF252139),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: (constraints.maxHeight - 44).clamp(
                  0,
                  double.infinity,
                ),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 650),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.quiz, color: Color(0xFFCDBAFF)),
                          const SizedBox(width: 10),
                          Text('CÂU ${_index + 1} / ${questions.length}'),
                          const Spacer(),
                          Text('Đúng: $correct'),
                        ],
                      ),
                      const SizedBox(height: 18),
                      LinearProgressIndicator(
                        value: _scoreKeeper.length / questions.length,
                        minHeight: 6,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      const SizedBox(height: 24),
                      Card(
                        color: const Color(0xFF2B263F),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 48,
                          ),
                          child: Text(
                            questions[_index].text,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 26, height: 1.4),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      _answerButton('ĐÚNG', Icons.check, Colors.green, true),
                      const SizedBox(height: 12),
                      _answerButton('SAI', Icons.close, Colors.red, false),
                      const SizedBox(height: 24),
                      Semantics(
                        label: 'Kết quả các câu đã trả lời',
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 8,
                          runSpacing: 8,
                          children: _scoreKeeper
                              .map(
                                (result) => Icon(
                                  result ? Icons.check_circle : Icons.cancel,
                                  color: result
                                      ? Colors.greenAccent
                                      : Colors.redAccent,
                                  semanticLabel: result ? 'Đúng' : 'Sai',
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _answerButton(String label, IconData icon, Color color, bool answer) {
    return SizedBox(
      height: 60,
      child: FilledButton.icon(
        onPressed: _finishing ? null : () => _answer(answer),
        icon: Icon(icon),
        label: Text(
          label,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        style: FilledButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}
