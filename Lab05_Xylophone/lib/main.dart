import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
void main() => runApp(const XylophoneApp());
class XylophoneApp extends StatelessWidget {
  const XylophoneApp({super.key});
  static const colors = <Color>[Color(0xFFE53935), Color(0xFFFF8F00), Color(0xFFFDD835), Color(0xFF43A047), Color(0xFF00ACC1), Color(0xFF1E88E5), Color(0xFF8E24AA)];
  Future<void> playNote(int number) async {
    final player = AudioPlayer();
    await player.play(AssetSource('note$number.wav'));
    player.onPlayerComplete.listen((_) => player.dispose());
  }
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Xylophone', debugShowCheckedModeBanner: false,
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.red), scaffoldBackgroundColor: const Color(0xFF17212B)),
    home: Scaffold(
      appBar: AppBar(title: const Text('Xylophone'), centerTitle: true, backgroundColor: const Color(0xFF17212B), foregroundColor: Colors.white),
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: Column(children: List.generate(7, (index) => Expanded(child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: SizedBox(width: double.infinity, child: ElevatedButton(
            onPressed: () => playNote(index + 1),
            style: ElevatedButton.styleFrom(backgroundColor: colors[index], foregroundColor: Colors.white, elevation: 3, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            child: Text('NỐT ${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2)),
          )),
        )))),
      )),
    ),
  );
}

