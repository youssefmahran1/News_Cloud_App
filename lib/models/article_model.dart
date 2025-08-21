class ArticleModel {
  final String image;     // مش nullable
  final String title;     // مش nullable
  final String subTitle;  // مش nullable (ممكن تبقى فاضية)

  const ArticleModel({
    required this.image,
    required this.title,
    required this.subTitle,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    final rawImg = (json['urlToImage'] as String? ?? '').trim();
    final rawTitle = (json['title'] as String? ?? '').trim();
    final rawDesc = (json['description'] as String? ?? '').trim();

    return ArticleModel(
      image: rawImg.isNotEmpty
          ? rawImg
          : 'https://via.placeholder.com/600x400?text=No+Image',
      title: rawTitle.isNotEmpty ? rawTitle : 'No Title',
      subTitle: rawDesc, 
    );
  }
}
