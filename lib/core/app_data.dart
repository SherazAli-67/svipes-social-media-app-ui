import 'package:svipes_social_app/constants/string_const.dart';
import 'package:svipes_social_app/core/asset_res.dart';
import 'package:svipes_social_app/core/models/post_model.dart';
import 'package:svipes_social_app/core/models/reel_model.dart';
import 'package:svipes_social_app/core/models/story_model.dart';

class AppData {
  static const stories = <StoryModel>[
    StoryModel(name: StringConst.addStory, isAddStory: true),
    StoryModel(name: 'Samera', image: AssetRes.storySamera),
    StoryModel(name: 'Julien', image: AssetRes.storyJulien),
    StoryModel(name: 'Mariane', image: AssetRes.storyMariane),
  ];

  static const posts = <PostModel>[
    PostModel(
      username: 'Jeremiah',
      avatar: AssetRes.postJeremiah,
      timeAgo: '19 hour ago',
      images: [AssetRes.postJeremiah, AssetRes.postBianca, AssetRes.storyJulien, AssetRes.storyMariane],
      likes: '4.2k',
      comments: '273',
      shares: '48',
    ),
    PostModel(
      username: 'Bianca',
      avatar: AssetRes.postBianca,
      timeAgo: '19 hour ago',
      images: [AssetRes.postBianca, AssetRes.postJeremiah, AssetRes.storySamera, AssetRes.storyJulien],
      likes: '4.2k',
      comments: '273',
      shares: '48',
    ),
  ];

  static const reels = <ReelModel>[
    ReelModel(
      username: '@harsh04',
      caption: 'Four layered giant burger... #wflove',
      likes: '4445',
      comments: '64',
      musicTitle: 'Avicii - Waiting For Love (ft.',
      orderLabel: StringConst.orderBiryani,
      avatar: AssetRes.reelAvatar,
      media: AssetRes.reelBackground,
      discImage: AssetRes.reelDisc,
    ),
  ];
}
