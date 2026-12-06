import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'config.dart';
import 'features/byoume/auth/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: supabaseUrl,
    anonKey: supabaseAnonKey,
  );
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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("สะพานเชื่อมผู้อ่านกับผู้สร้าง", style: TextStyle(fontSize: 22)),
            const SizedBox(height: 20),
            const Text("ดูของแท้ • พูดคุยอย่างสุขใจ • ส่งกำลังใจให้คนสร้างสรรค์ ❤️"),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
              child: const Text("ไปหน้าเข้าสู่ระบบ"),
            ),
          ],
        ),
      ),
    );
  }
}
