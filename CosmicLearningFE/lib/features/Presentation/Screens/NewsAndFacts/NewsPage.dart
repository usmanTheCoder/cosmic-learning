import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../data/models/profileModel/UserIdentification.dart';
import '../../Providers/newsProvider/newProvider.dart';
import 'DetailedArticle.dart';
import 'NewArticle.dart';

class NewsPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: News(),
    );
  }
}

class News extends ConsumerStatefulWidget {
  @override
  ConsumerState<News> createState() => _NewsState();
}

class _NewsState extends ConsumerState<News> {
  PageController pageController = PageController();
  int currentPage = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(Duration(seconds: 5), (_) {
      final articles = ref.read(allNewsProvider).maybeWhen(
        data: (list) => list,
        orElse: () => [],
      );
      if (articles.isEmpty) return;

      if (currentPage < articles.length - 1) {
        currentPage++;
      } else {
        currentPage = 0;
      }

      pageController.animateToPage(
        currentPage,
        duration: Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    pageController.dispose();
    super.dispose();
  }

  Widget buildCarousel(List<NewsArticle> articles) {
    if (articles.isEmpty) {
      return SizedBox(
        height: 300,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.newspaper, size: 56, color: Colors.white24),
              SizedBox(height: 12),
              Text("No articles available", style: TextStyle(color: Colors.white38, fontSize: 16)),
            ],
          ),
        ),
      );
    }

    return SizedBox(
      height: 300,
      child: PageView.builder(
        controller: pageController,
        itemCount: articles.length,
        onPageChanged: (int page) {
          setState(() {
            currentPage = page;
          });
        },
        itemBuilder: (context, index) {
          final article = articles[index];
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailedArticlePage(article: article),
              ),
            ),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black26, blurRadius: 8, offset: Offset(5, 5)),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Stack(
                  children: [
                    Image.network(
                      article.imageUrl,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: Colors.blue[300],
                        child: Icon(Icons.image, size: 100, color: Colors.grey),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: EdgeInsets.all(15),
                        color: Colors.black54,
                        child: Text(
                          article.title,
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 20,
                      left: 10,
                      child: IconButton(
                        onPressed: () => context.go('/dashboard'),
                        icon: Icon(Icons.arrow_back, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildArticleSection(String title, AsyncValue<List<NewsArticle>> articlesValue) {
    return articlesValue.when(
      data: (articles) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Text(
              title,
              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: articles.length,
              itemBuilder: (context, index) {
                final article = articles[index];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => DetailedArticlePage(article: article)),
                  ),
                  child: Container(
                    width: 250,
                    margin: EdgeInsets.all(10),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Stack(
                        children: [
                          Image.network(
                            article.imageUrl,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: Colors.blue[300],
                              child: Icon(Icons.image, size: 100, color: Colors.grey),
                            ),
                          ),
                          Positioned(
                            top: 10,
                            right: 10,
                            child: IconButton(
                              icon: Icon(Icons.bookmark_border, color: Colors.white),
                              onPressed: () async {
                                final uid = Identification.uId;
                                if (uid == null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Not logged in")),
                                  );
                                  return;
                                }
                                try {
                                  final docRef = FirebaseFirestore.instance
                                      .collection('users').doc(uid)
                                      .collection('bookmarks').doc(article.id.toString());
                                  final existing = await docRef.get();
                                  if (existing.exists) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text("Already bookmarked")),
                                    );
                                  } else {
                                    await docRef.set({
                                      'articleId': article.id,
                                      'title': article.title,
                                      'imageUrl': article.imageUrl,
                                      'url': article.url,
                                      'publishedAt': article.publishedAt.toIso8601String(),
                                      'newsSite': article.newsSite,
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text("Added to bookmarks")),
                                    );
                                  }
                                } catch (_) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Error bookmarking")),
                                  );
                                }
                              },
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              padding: EdgeInsets.all(10),
                              color: Colors.black54,
                              child: Text(
                                article.title,
                                style: TextStyle(
                                    color: Colors.white, fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      loading: () => const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator(color: Colors.white)),
      ),
      error: (err, _) => SizedBox(
        height: 200,
        child: Center(child: Text("Error loading $title", style: const TextStyle(color: Colors.white70))),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allNews = ref.watch(allNewsProvider);
    final humanNews = ref.watch(humanNewsProvider);
    final earthNews = ref.watch(earthNewsProvider);
    final solarNews = ref.watch(solarNewsProvider);

    return Container(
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
      child: SingleChildScrollView(
        child: Column(
          children: [
            allNews.when(
              data: (articles) => buildCarousel(articles),
              loading: () => const SizedBox(
                height: 300,
                child: Center(child: CircularProgressIndicator(color: Colors.white)),
              ),
              error: (_, __) => const SizedBox(
                height: 300,
                child: Center(child: Text("Error loading articles", style: TextStyle(color: Colors.white70))),
              ),
            ),
            buildArticleSection("News Releases", allNews),
            buildArticleSection("Humans in Space", humanNews),
            buildArticleSection("Earth", earthNews),
            buildArticleSection("Solar System", solarNews),
          ],
        ),
      ),
    );
  }
}