class PostModel {
  final String id;
  final String userId;
  final String? userName;
  final String content;
  final String? imageUrl;
  final DateTime createdAt;
  final int likeCount;
  final bool isLikedByme;
  PostModel({
    required this.id,
    required this.userId,
    this.userName,
    this.imageUrl,
    required this.content,
    required this.createdAt,
    this.likeCount = 0,
    this.isLikedByMe = false,
  });
  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'].toString(),
      userId: json['user_id'].toString(),
      userName: json['user_name'],
      content: json['content'],
      imageUrl: json['image_url'],
      createdAt: DateTime.parse(json['created_at']),
      likeCout: json['like_count'] ??0,
      isLikedByMe:json['is_liked_by_me'] ?? false,
);
  }
}
