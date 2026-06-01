class Post {
  final String id;
  final String author;
  final String avatarChar;
  final String tag;
  final String content;
  int likes;
  final String timeString;
  bool isLiked;

  Post({
    required this.id,
    required this.author,
    required this.avatarChar,
    required this.tag,
    required this.content,
    required this.likes,
    required this.timeString,
    this.isLiked = false,
  });

  factory Post.fromMap(Map<String, dynamic> map) {
    return Post(
      id: map['id'] ?? '',
      author: map['author'] ?? '',
      avatarChar: map['avatarChar'] ?? 'A',
      tag: map['tag'] ?? 'General',
      content: map['content'] ?? '',
      likes: map['likes'] ?? 0,
      timeString: map['timeString'] ?? '',
      isLiked: map['isLiked'] ?? false,
    );
  }

  void toggleLike() {
    isLiked = !isLiked;
    if (isLiked) {
      likes++;
    } else {
      likes--;
    }
  }
}
