import 'package:cosmic_learning/features/Presentation/Screens/NewsAndFacts/NewArticle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../Providers/bookmarksProvider/bookMarksProviders.dart';
import 'DetailedArticle.dart';

class BookmarksPage extends ConsumerWidget {
  const BookmarksPage({super.key});

  Widget buildCard(BuildContext context, WidgetRef ref, Map article) {
    final imageUrl = article['imageUrl'] ?? "";

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            Colors.deepPurple,
            Colors.blueAccent,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ListTile(
        leading: imageUrl.isNotEmpty
            ? Image.network(imageUrl, width: 70, fit: BoxFit.cover)
            : const Icon(Icons.image_not_supported, color: Colors.white),

        title: Text(
          article['title'] ?? "No title",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [

            IconButton(
              icon: const Icon(Icons.delete, color: Colors.white),
              onPressed: () async {

              final response = await ref
                    .read(bookmarkControllerProvider.notifier)
                    .deleteBookmark(article['articleId']);

              if(response.statusCode == 200){

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("bookmark deleted"))
                );
              }else if(response.statusCode == 409){

                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("already bookmarked ⚠️⚠️"))
                );

              }else{

                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("error bookmarking the article"))
                );


              }

                ref.invalidate(bookmarksProvider);

              },
            ),

            const Icon(Icons.arrow_forward_ios,
                color: Colors.white, size: 18),
          ],
        ),

        onTap: () {

          DateTime publishedAt =
              DateTime.tryParse(article['publishedAt'] ?? '') ??
                  DateTime.now();

          NewsArticle newsArticle = NewsArticle(
            id: article['articleId'],
            title: article['title'],
            summary: null,
            imageUrl: article['imageUrl'],
            url: article['url'],
            publishedAt: publishedAt,
            newsSite: '',
          );

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailedArticlePage(article: newsArticle),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final bookmarks = ref.watch(bookmarksProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: const Text("Bookmarks",
            style: TextStyle(color: Colors.white)),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0A0E1A),
              Color(0xFF1A0A2E),
              Color(0xFF0D1B2A),
            ],
          ),
        ),

        child: bookmarks.when(

          loading: () =>
          const Center(child: CircularProgressIndicator(color: Colors.white)),

          error: (err, stack) =>
              Center(child: Text(err.toString(), style: const TextStyle(color: Colors.white70))),

          data: (data) {

            if (data.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.bookmark_border, size: 64, color: Colors.white38),
                    SizedBox(height: 16),
                    Text(
                      "No bookmarks yet",
                      style: TextStyle(fontSize: 18, color: Colors.white60),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Save articles to read later",
                      style: TextStyle(fontSize: 13, color: Colors.white38),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                return buildCard(context, ref, data[index]);
              },
            );
          },
        ),
      ),
    );
  }
}