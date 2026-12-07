import 'create_post.dart';
import '../models/post_model.dart';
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
List<PostModel> postList = [];
bool isLoadingFeed = true;

Future<void> loadFeed() async {
  final response = await Supabase.instance.client
      .from('posts_with_like_info')
      .select()
      .order('created_at', ascending: false);

  setState(() {
      List<PostModel> tempList = [];
  final user = Supabase.instance.client.auth.currentUser;

  for (var json in response) {
    bool liked = false;

    if (user != null) {
      final checkLike = await Supabase.instance.client
          .from('post_likes')
          .select()
          .eq('post_id', json['id'])
          .eq('user_id', user.id);

      if (checkLike.isNotEmpty) {
        liked = true;
      }
    }

    tempList.add(PostModel(
      id: json['id'].toString(),
      userId: json['user_id'].toString(),
      userName: json['user_name'],
      content: json['content'],
      imageUrl: json['image_url'],
      createdAt: DateTime.parse(json['created_at']),
      likeCount: json['like_count'] ?? 0,
      isLikedByMe: liked,
    ));
  }

  setState(() {
    postList = tempList;
    isLoadingFeed = false;
  });


    isLoadingFeed = false;
  });
}
@override
void initState() {
  super.initState();
  loadFeed();
}
body: isLoadingFeed
    ? const Center(child: CircularProgressIndicator())
    : ListView.builder(
  padding: const EdgeInsets.all(20),
  itemCount: postList.length,
  itemBuilder: (context, index) {
    final post = postList[index];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "👤 ${post.userName ?? post.userId}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(post.content),
            const SizedBox(height: 12),
            Row(
              children: [
                IconButton(
                  onPressed: () => toggleLike(post.id),
                  icon: Icon(
                    post.isLikedByMe ? Icons.favorite : Icons.favorite_border,
                    color: post.isLikedByMe ? Colors.red : Colors.grey,
                  ),
                ),
                Text("❤️ ${post.likeCount}"),
              ],
            )
          ],
        ),
      ),
    );

  },
);


floatingActionButton: FloatingActionButton(
  onPressed: () async {
    final refresh = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CreatePostPage()),
    );
    if (refresh == true) {
      loadFeed();
    }
  },
  child: const Icon(Icons.add),
),
Future<void> toggleLike(String postId) async {
  final user = Supabase.instance.client.auth.currentUser;
  if(user == null) return;

  try{
    final exist = await Supabase.instance.client
        .from('post_likes')
        .select()
        .eq('post_id', postId)
        .eq('user_id', user.id);

    if(exist.isNotEmpty){
      // ❌ ยกเลิกไลค์
      await Supabase.instance.client
          .from('post_likes')
          .delete()
          .eq('post_id', postId)
          .eq('user_id', user.id);
    }else{
      // ✅ กดไลค์
      await Supabase.instance.client.from('post_likes').insert({
        'post_id': postId,
        'user_id': user.id,
      });
    }
    loadFeed(); // โหลด Feed ใหม่เพื่ออัปเดตค่า!!
  }catch(e){
    if(mounted){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("ผิดพลาด: $e")));
    }
  }
}
