class NewsArticle {
  final String title;
  final String? description;
  final String? content;
  final String? author;
  final String? urlToImage;
  final String? url;
  final String? publishedAt;

  NewsArticle({
    required this.title,
    this.description,
    this.content,
    this.author,
    this.urlToImage,
    this.url,
    this.publishedAt,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      title: json['title'] ?? '',
      description: json['description'],
      content: json['content'],
      author: json['author'],
      urlToImage: json['urlToImage'],
      url: json['url'], 
      publishedAt: json['publishedAt'],
    );
  }
}
