import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tintuc/models/news_model.dart';
import 'package:tintuc/constants/api_keys.dart';

class NewsApiService {
  Future<List<NewsArticle>> fetchNews(String category) async {
    final url =
        '${ApiConstants.baseUrl}/top-headlines?country=us&category=$category&apiKey=${ApiConstants.apiKey}';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception('Không thể tải tin tức');
    }

    final Map<String, dynamic> data = jsonDecode(response.body);

    if (data['status'] != 'ok') {
      throw Exception(data['message'] ?? 'API lỗi');
    }

    return (data['articles'] as List)
        .map((e) => NewsArticle.fromJson(e))
        .toList();
  }

  Future<List<NewsArticle>> searchNews(String keyword) async {
    final url =
        '${ApiConstants.baseUrl}/everything?q=$keyword&sortBy=publishedAt&language=en&apiKey=${ApiConstants.apiKey}';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception('Không thể tìm kiếm');
    }

    final Map<String, dynamic> data = jsonDecode(response.body);

    if (data['status'] != 'ok') {
      throw Exception(data['message'] ?? 'API lỗi');
    }

    return (data['articles'] as List)
        .map((e) => NewsArticle.fromJson(e))
        .toList();
  }
}
