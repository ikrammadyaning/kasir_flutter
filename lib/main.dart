import 'package:flutter/material.dart';

import 'pages/login.dart';

void main() {
  runApp(const AplikasiKasir());
}

class AplikasiKasir extends StatelessWidget {
  const AplikasiKasir({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Kasir',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3156D8)),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}
