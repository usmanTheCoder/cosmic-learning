class NewsArticle {
  final int id;
  final String title;
  final String? summary;
  final String imageUrl;
  final String url;
  final DateTime publishedAt;
  final String newsSite;

  bool isBookmarked;
  bool isFavourite;

  NewsArticle({
    required this.id,
    required this.title,
    required this.summary,
    required this.imageUrl,
    required this.url,
    required this.publishedAt,
    required this.newsSite,
    this.isBookmarked = false,
    this.isFavourite = false,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      id: json['id'],
      title: json['title'] ?? '',
      summary: json['summary'] ?? '',
      imageUrl: json['image_url'] ?? '',
      url: json['url'] ?? '',
      publishedAt: DateTime.tryParse(json['published_at'] ?? '') ?? DateTime.now(),
      newsSite: json['news_site'] ?? '',
    );
  }
}
