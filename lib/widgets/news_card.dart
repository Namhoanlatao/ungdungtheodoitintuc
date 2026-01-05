import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:tintuc/models/news_model.dart';
import 'package:tintuc/main.dart'; 

class NewsCard extends StatelessWidget {
  final NewsArticle article;
  final VoidCallback onTap;
  final VoidCallback onSave;

  const NewsCard({
    super.key,
    required this.article,
    required this.onTap,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
   
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            spreadRadius: 0,
            offset: const Offset(0, 8), 
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            
                Stack(
                  children: [
                    _buildImage(),
                
                    Positioned(
                      top: 12,
                      right: 12,
                      child: InkWell(
                        onTap: onSave,
                        borderRadius: BorderRadius.circular(50),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: Colors.white
                                  .withOpacity(0.85), 
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(color: Colors.black12, blurRadius: 4)
                              ]),
                          child: const Icon(Icons.bookmark_border_rounded,
                              size: 22, color: TintucApp.kPrimaryColor),
                        ),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Row(
                        children: [
 
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: TintucApp.kPrimaryColor.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              article.author?.isNotEmpty == true
                                  ? article.author!
                                  : 'Tin Mới',
                              style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: TintucApp.kPrimaryColor),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 10),

                          Icon(Icons.access_time_rounded,
                              size: 14, color: Colors.grey.shade400),
                          const SizedBox(width: 4),
                          Text(
                            article.publishedAt != null &&
                                    article.publishedAt!.length >= 10
                                ? article.publishedAt!.substring(0, 10)
                                : '',
                            style: TextStyle(
                                fontSize: 12, color: Colors.grey.shade500),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        article.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  height: 1.3,
                                ),
                      ),
                      const SizedBox(height: 8),

                      if (article.description != null &&
                          article.description!.isNotEmpty)
                        Text(
                          article.description!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(height: 1.5),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (article.urlToImage == null || article.urlToImage!.isEmpty) {
      return _imagePlaceholder();
    }

    return CachedNetworkImage(
      imageUrl: article.urlToImage!,
      height: 220,
      width: double.infinity,
      fit: BoxFit.cover,
      placeholder: (_, __) => _loadingPlaceholder(),
      errorWidget: (_, __, ___) => _imagePlaceholder(),
    );
  }

  Widget _loadingPlaceholder() {
    return Container(
      height: 220,
      width: double.infinity,
      color: Colors.grey.shade200,
      child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
          color: Colors.grey.shade200,
          image: const DecorationImage(
              image: AssetImage(
                  'assets/images/placeholder.png'), 
              fit: BoxFit.cover,
              opacity: 0.2)),
      child: const Center(
        child: Icon(Icons.broken_image_rounded, size: 50, color: Colors.grey),
      ),
    );
  }
}
