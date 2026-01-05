import 'package:flutter/material.dart';
import 'package:tintuc/models/news_model.dart';
import 'package:tintuc/pages/news_detail_page.dart';
import 'package:tintuc/widgets/news_card.dart'; 

class SavedNewsPage extends StatelessWidget {
  final List<NewsArticle> savedArticles;

  const SavedNewsPage({super.key, required this.savedArticles});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Đã Lưu Trữ')),
      body: savedArticles.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bookmarks_outlined,
                      size: 80, color: Colors.grey.shade300),
                  const SizedBox(height: 16),
                  Text('Chưa có bài viết nào được lưu.',
                      style: TextStyle(color: Colors.grey.shade600)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 10),
              itemCount: savedArticles.length,
              itemBuilder: (_, i) {
                return NewsCard(
                  article: savedArticles[i],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            NewsDetailPage(article: savedArticles[i]),
                      ),
                    );
                  },
                  onSave: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text('Chức năng bỏ lưu chưa cài đặt (Demo)')));
                  },
                );
              }),
    );
  }
}
