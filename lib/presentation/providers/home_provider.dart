import 'package:material_ui/material_ui.dart';
import 'package:svipes_social_app/core/app_data.dart';
import 'package:svipes_social_app/core/models/post_model.dart';

class HomeProvider extends ChangeNotifier {
  final Map<int, int> _carouselIndexes = {};
  final Map<int, bool> _savedPosts = {};
  final Map<int, bool> _liked = {};

  List<PostModel> get posts => AppData.posts;

  int carouselIndex(int postIndex) => _carouselIndexes[postIndex] ?? 0;

  bool isSaved(int postIndex) => _savedPosts[postIndex] ?? posts[postIndex].isSaved;

  bool isLiked(int postIndex) => _liked[postIndex] ?? false;

  void setCarouselIndex(int postIndex, int page) {
    _carouselIndexes[postIndex] = page;
    notifyListeners();
  }

  void toggleSave(int postIndex) {
    _savedPosts[postIndex] = !isSaved(postIndex);
    notifyListeners();
  }

  void toggleLike(int postIndex) {
    _liked[postIndex] = !isLiked(postIndex);
    notifyListeners();
  }

  void likeIfNeeded(int postIndex) {
    if (isLiked(postIndex)) return;
    _liked[postIndex] = true;
    notifyListeners();
  }
}
