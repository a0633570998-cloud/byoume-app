import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeFeedPage extends StatefulWidget {
  const HomeFeedPage({super.key});

  @override
  State<HomeFeedPage> createState() => _HomeFeedPageState();
}

class _HomeFeedPageState extends State<HomeFeedPage> {
  final user = Supabase.instance.client.auth.currentUser;

  Future<void> _signOut() async {
    await Supabase.instance.client.auth.signOut();
    if (!mounted) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Byoume Feed 💖"),
        actions: [
          IconButton(
            onPressed: _signOut,
            icon: const Icon(Icons.logout),
            tooltip: "ออกจากระบบ",
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "ยินดีต้อนรับคุณ ${user?.email ?? "ผู้ใช้"} !! ❤️",
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height:30),
            const Expanded(
              child: Center(
                child: Text("✨ ที่นี่จะเป็นฟีดแสดงผลงานของเหล่าคนสร้างสรรค์ ในภายหลัง!! ✨"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

