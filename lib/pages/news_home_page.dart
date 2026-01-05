import 'package:flutter/material.dart';
import 'package:tintuc/services/news_api_service.dart';
import 'package:tintuc/models/news_model.dart';
import 'package:tintuc/widgets/news_card.dart';
import 'package:tintuc/widgets/category_selector.dart';
import 'package:tintuc/pages/news_detail_page.dart';
import 'package:tintuc/pages/saved_news_page.dart';
import 'package:tintuc/main.dart';
import 'package:tintuc/pages/login_page.dart'; 

class NewsHomePage extends StatefulWidget {
  const NewsHomePage({super.key});

  @override
  State<NewsHomePage> createState() => _NewsHomePageState();
}

class _NewsHomePageState extends State<NewsHomePage> {
  final NewsApiService _apiService = NewsApiService();
  String _selectedCategory = 'general';
  final List<NewsArticle> _tempSaved = []; 

  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PREMIUM NEWS'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmarks_rounded),
            tooltip: 'Tin đã lưu',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SavedNewsPage(savedArticles: _tempSaved),
              ),
            ),
          ),

          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Đăng xuất',
            onPressed: _logout,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Tìm kiếm chủ đề, bài viết...',
                prefixIcon:
                    const Icon(Icons.search_rounded, color: Colors.grey),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: TintucApp.kAccentColor),
                ),
              ),
              onSubmitted: (value) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Tìm kiếm: $value (Demo)')),
                );
              },
            ),
          ),

          CategorySelector(
            categories: const [
              'general',
              'business',
              'technology',
              'sports',
              'health',
              'science',
              'entertainment'
            ],
            selected: _selectedCategory,
            onSelected: (cat) => setState(() => _selectedCategory = cat),
          ),

          Expanded(
            child: FutureBuilder<List<NewsArticle>>(
              future: _apiService.fetchNews(_selectedCategory),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: TintucApp.kAccentColor,
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return _buildErrorWidget();
                }

                final news = snapshot.data ?? [];

                if (news.isEmpty) {
                  return const Center(child: Text('Không có tin tức nào.'));
                }

                return RefreshIndicator(
                  color: TintucApp.kAccentColor,
                  onRefresh: () async => setState(() {}),
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 20),
                    itemCount: news.length,
                    itemBuilder: (context, index) {
                      return NewsCard(
                        article: news[index],
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => NewsDetailPage(
                                article: news[index],
                              ),
                            ),
                          );
                        },
                        onSave: () {
                          setState(() => _tempSaved.add(news[index]));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content:
                                  const Text('Đã lưu bài viết thành công!'),
                              backgroundColor: Colors.green.shade600,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline_rounded,
              size: 60, color: Colors.red.shade300),
          const SizedBox(height: 16),
          const Text('Không thể tải dữ liệu.', style: TextStyle(fontSize: 16)),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: () => setState(() {}),
            icon: const Icon(Icons.refresh),
            label: const Text('Thử lại'),
            style: ElevatedButton.styleFrom(
              backgroundColor: TintucApp.kAccentColor,
            ),
          )
        ],
      ),
    );
  }
}
