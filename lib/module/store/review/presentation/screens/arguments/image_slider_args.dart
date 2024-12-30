class ImageSliderArgs {
  final List<UserModel> imageUrls;
  ImageSliderArgs({required this.imageUrls});
}

class UserModel {
  UserModel(this.stories);

  final List<StoryModel> stories;
}

class StoryModel {
  StoryModel(this.imageUrl);

  final String imageUrl;
}
