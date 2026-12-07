class Post {
  Post({
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl,
    this.avatarImage,
  });

  final String userName;
  final String postContent;
  final String date;
  int numOfLikes; // mutable: DetailScreen increments it
  final String? imageUrl; // network url (null/empty = no image)
  final String? avatarImage; // network url, asset path, or null/empty = person icon

  bool get hasImage => imageUrl != null && imageUrl!.isNotEmpty;
}
