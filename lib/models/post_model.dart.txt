class PostModel {
  final String id;
  final String userId;
  final String? userName;
  final String content;
  final String? imageUrl;
  final DateTime createdAt;

  PostModel({
    required this.id,
    required this.userId,
    this.userName,
    this.imageUrl,
    required this.content,
    required this.createdAt,
  });

  // แปลงข้อมูลจาก JSON ของ Supabase มาเป็น Object ของเรา
  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'].toString(),
      userId: json['user_id'].toString(),
      userName: json['user_name'],
      content: json['content'],
      imageUrl: json['image_url'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
