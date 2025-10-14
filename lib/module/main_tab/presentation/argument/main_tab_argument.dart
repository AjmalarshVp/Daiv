class MainTabArgument {
  final int index;
  final String? url;
  final int? id;
  final bool? isLiked;
  final int? count;
  final int? bookId;

  MainTabArgument(
      {this.index = 0,
      this.url = "",
      this.isLiked,
      this.id,
      this.count = 0,
      this.bookId = 0});
}
