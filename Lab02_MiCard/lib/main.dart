import 'package:flutter/material.dart';

void main() {
  runApp(const MiCardApp());
}

class MiCardApp extends StatelessWidget {
  const MiCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MiCard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF102A43),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF102A43),
      ),
      home: const MiCardPage(),
    );
  }
}

class MiCardPage extends StatelessWidget {
  const MiCardPage({super.key});

  // Thay thông tin mẫu bằng thông tin của bạn trước khi quay demo.
  static const name = 'Nguyễn Minh An';
  static const role = 'FLUTTER DEVELOPER';
  static const email = 'minhan@example.com';
  static const phone = '+84 900 123 456';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MiCard'),
        centerTitle: true,
        backgroundColor: const Color(0xFF102A43),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 132,
                  height: 132,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF79D6B3), width: 3),
                    color: const Color(0xFF1C4561),
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    size: 84,
                    color: Color(0xFFB8E8D8),
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'cursive',
                    fontSize: 34,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  role,
                  style: TextStyle(
                    color: Color(0xFFB8E8D8),
                    fontSize: 13,
                    letterSpacing: 3,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  width: 54,
                  height: 1,
                  color: const Color(0xFF79D6B3),
                ),
                const SizedBox(height: 26),
                _ContactCard(
                  icon: Icons.phone_rounded,
                  text: phone,
                  semantics: 'Số điện thoại',
                ),
                const SizedBox(height: 14),
                _ContactCard(
                  icon: Icons.email_rounded,
                  text: email,
                  semantics: 'Địa chỉ email',
                ),
                const SizedBox(height: 24),
                const Text(
                  'DIGITAL BUSINESS CARD',
                  style: TextStyle(
                    color: Color(0xFF8EA8BA),
                    fontSize: 10,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.icon,
    required this.text,
    required this.semantics,
  });

  final IconData icon;
  final String text;
  final String semantics;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFF7FAFC),
      elevation: 2,
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF168A72), size: 26),
        title: Text(
          text,
          style: const TextStyle(
            color: Color(0xFF243B53),
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(semantics, style: const TextStyle(color: Color(0xFF627D98))),
      ),
    );
  }
}

