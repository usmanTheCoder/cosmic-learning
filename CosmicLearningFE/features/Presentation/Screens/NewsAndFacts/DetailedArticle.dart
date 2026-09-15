import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/Services/bookMarkService/bookMarksService.dart';
import '../../../data/models/profileModel/UserIdentification.dart';
import 'NewArticle.dart';

class DetailedArticlePage extends ConsumerStatefulWidget {

  final NewsArticle article;

  const DetailedArticlePage({super.key, required this.article});

  @override
  ConsumerState<DetailedArticlePage> createState() =>
      _DetailedArticlePageState();
}

class _DetailedArticlePageState extends ConsumerState<DetailedArticlePage> {

  bool bookmarked = false;
  bool favourite = false;

  final BookmarkService service = BookmarkService();

  @override
  Widget build(BuildContext context) {

    final article = widget.article;

    return Scaffold(

      appBar: AppBar(
        title: const Text("Article"),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Image.network(
              article.imageUrl,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 250,
                  color: Colors.grey[300],
                  child: const Icon(Icons.image, size: 80),
                );
              },
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    article.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    article.summary ?? "no Summary available",
                    style: const TextStyle(fontSize: 16),
                  ),

                  const SizedBox(height: 30),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}