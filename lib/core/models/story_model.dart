class StoryModel {
  final String name;
  final String? image;
  final bool isAddStory;

  const StoryModel({
    required this.name,
    this.image,
    this.isAddStory = false,
  });
}
