import 'package:material_ui/material_ui.dart';
import 'package:svipes_social_app/core/app_data.dart';
import 'package:svipes_social_app/core/models/reel_model.dart';

class ReelsProvider extends ChangeNotifier {
  int _currentIndex = 0;
  final Map<int, bool> _liked = {};
  final Map<int, bool> _following = {};

  List<ReelModel> get reels => AppData.reels;

  int get currentIndex => _currentIndex;

  bool isLiked(int index) => _liked[index] ?? false;

  bool isFollowing(int index) => _following[index] ?? reels[index].isFollowing;

  void setCurrentIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  void toggleLike(int index) {
    _liked[index] = !isLiked(index);
    notifyListeners();
  }

  void likeIfNeeded(int index) {
    if (isLiked(index)) return;
    _liked[index] = true;
    notifyListeners();
  }

  void toggleFollow(int index) {
    _following[index] = !isFollowing(index);
    notifyListeners();
  }
}
