import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const IAmRichApp());
}

// Giao diện tĩnh nên dùng StatelessWidget, chưa cần quản lý trạng thái.
class IAmRichApp extends StatelessWidget {
  const IAmRichApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'I Am Rich',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        scaffoldBackgroundColor: const Color(0xFFFFF8FF),
      ),
      home: const RichPage(),
    );
  }
}

class RichPage extends StatelessWidget {
  const RichPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('I Am Rich'),
        centerTitle: true,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.black,
        // Biểu tượng từ package cupertino_icons.
        leading: const Icon(CupertinoIcons.suit_diamond),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            // Ảnh được đóng gói cùng ứng dụng, không cần mạng để hiển thị.
            child: Image.asset(
              'images/diamond.png',
              width: 300,
              fit: BoxFit.contain,
              semanticLabel: 'Viên kim cương xanh',
            ),
          ),
        ),
      ),
    );
  }
}
