import 'package:flutter/material.dart';
import 'config.dart';

void main() {
  runApp(const ByoumeApp());
}

class ByoumeApp extends StatelessWidget {
  const ByoumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Byoume',
      theme: ThemeData(primarySwatch: Colors.pink),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Byoume 💖")),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("สะพานเชื่อมผู้อ่านกับผู้สร้าง", style: TextStyle(fontSize: 22)),
            SizedBox(height: 20),
            Text("ดูของแท้ • พูดคุยอย่างสุขใจ • ส่งกำลังใจให้คนสร้างสรรค์ ❤️")
          ],
        ),
      ),
    );
  }
}
