class PostModel {
  final String username;
  final String avatar;
  final String timeAgo;
  final List<String> images;
  final String likes;
  final String comments;
  final String shares;
  final bool isSaved;

  const PostModel({
    required this.username,
    required this.avatar,
    required this.timeAgo,
    required this.images,
    required this.likes,
    required this.comments,
    required this.shares,
    this.isSaved = false,
  });
}
