import 'package:svipes_social_app/constants/string_const.dart';
import 'package:svipes_social_app/core/asset_res.dart';
import 'package:svipes_social_app/core/models/post_model.dart';
import 'package:svipes_social_app/core/models/reel_model.dart';
import 'package:svipes_social_app/core/models/story_model.dart';

class AppData {
  static const reelsUrl = <String>[
    'https://videos.pexels.com/video-files/28314808/12358038_2160_3840_30fps.mp4',
    'https://videos.pexels.com/video-files/40581530/17341330_2160_3840_30fps.mp4',
    'https://videos.pexels.com/video-files/36244117/15370450_1080_1920_24fps.mp4',
  ];

  static const stories = <StoryModel>[
    StoryModel(name: StringConst.addStory, isAddStory: true),
    StoryModel(name: 'Samera', image: AssetRes.storySamera),
    StoryModel(name: 'Julien', image: AssetRes.storyJulien),
    StoryModel(name: 'Mariane', image: AssetRes.storyMariane),
    StoryModel(name: 'Samera', image: AssetRes.storySamera),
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

  static final reels = <ReelModel>[
    ReelModel(
      username: '@harsh04',
      caption: 'Four layered giant burger... #wflove',
      likes: '4445',
      comments: '64',
      musicTitle: 'Avicii - Waiting For Love (ft.',
      orderLabel: StringConst.orderBiryani,
      avatar: AssetRes.reelAvatar,
      media: reelsUrl[0],
      discImage: AssetRes.reelDisc,
    ),
    ReelModel(
      username: '@jeremiah',
      caption: 'Street vibes all day... #svipes',
      likes: '2.1k',
      comments: '128',
      musicTitle: 'Original Audio - Jeremiah',
      orderLabel: StringConst.orderBiryani,
      avatar: AssetRes.postJeremiah,
      media: reelsUrl[1],
      discImage: AssetRes.reelDisc,
    ),
    ReelModel(
      username: '@bianca',
      caption: 'Weekend mood unlocked... #wflove',
      likes: '891',
      comments: '42',
      musicTitle: 'Avicii - Waiting For Love (ft.',
      orderLabel: StringConst.orderBiryani,
      avatar: AssetRes.postBianca,
      media: reelsUrl[2],
      discImage: AssetRes.reelDisc,
    ),
  ];
}
