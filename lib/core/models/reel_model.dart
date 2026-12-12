class ReelModel {
  final String username;
  final String caption;
  final String likes;
  final String comments;
  final String musicTitle;
  final String orderLabel;
  final String avatar;
  final String media;
  final String discImage;
  final bool isFollowing;

  const ReelModel({
    required this.username,
    required this.caption,
    required this.likes,
    required this.comments,
    required this.musicTitle,
    required this.orderLabel,
    required this.avatar,
    required this.media,
    required this.discImage,
    this.isFollowing = false,
  });
}
