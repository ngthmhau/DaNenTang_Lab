import 'package:flutter/material.dart';

import 'story_brain.dart';

class DestiniApp extends StatelessWidget {
  const DestiniApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Destini',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(brightness: Brightness.dark),
    home: const StoryPage(),
  );
}

class StoryPage extends StatefulWidget {
  const StoryPage({super.key});
  @override
  State<StoryPage> createState() => _StoryPageState();
}

class _StoryPageState extends State<StoryPage> {
  final _brain = StoryBrain();
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('images/background.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: ColoredBox(
        color: Colors.black54,
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Text(
                      'DESTINI',
                      style: TextStyle(fontSize: 20, letterSpacing: 6),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 40),
                          child: Text(
                            _brain.current.title,
                            style: const TextStyle(fontSize: 27, height: 1.6),
                          ),
                        ),
                      ),
                    ),
                    _choice(_brain.current.choice1, Colors.red.shade700, 1),
                    const SizedBox(height: 16),
                    Visibility(
                      visible: !_brain.current.isEnding,
                      child: _choice(
                        _brain.current.choice2,
                        Colors.blue.shade700,
                        2,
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
  Widget _choice(String text, Color color, int choice) => SizedBox(
    width: double.infinity,
    height: 70,
    child: FilledButton(
      onPressed: () => setState(() => _brain.choose(choice)),
      style: FilledButton.styleFrom(backgroundColor: color),
      child: Text(text, style: const TextStyle(fontSize: 19)),
    ),
  );
}
