// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/profileModel/UserIdentification.dart';
import 'NewArticle.dart';

class DetailedArticlePage extends ConsumerStatefulWidget {
  final NewsArticle article;
  const DetailedArticlePage({super.key, required this.article});

  @override
  ConsumerState<DetailedArticlePage> createState() => _DetailedArticlePageState();
}

class _DetailedArticlePageState extends ConsumerState<DetailedArticlePage> {
  bool _bookmarked = false;
  bool _bookmarking = false;

  String _formatDate(DateTime dt) {
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[dt.month]} ${dt.day}, ${dt.year}';
  }

  Future<void> _toggleBookmark() async {
    if (_bookmarking) return;
    setState(() => _bookmarking = true);

    final uid = Identification.uId;
    if (uid == null) {
      _showSnack('Not logged in');
      setState(() => _bookmarking = false);
      return;
    }

    final article = widget.article;
    try {
      final docRef = FirebaseFirestore.instance
          .collection('users').doc(uid)
          .collection('bookmarks').doc(article.id.toString());
      final existing = await docRef.get();
      if (existing.exists) {
        _showSnack('Already bookmarked');
      } else {
        await docRef.set({
          'articleId': article.id,
          'title': article.title,
          'imageUrl': article.imageUrl,
          'url': article.url,
          'publishedAt': article.publishedAt.toIso8601String(),
          'newsSite': article.newsSite,
        });
        setState(() => _bookmarked = true);
        _showSnack('Bookmarked');
      }
    } catch (_) {
      _showSnack('Error saving bookmark');
    } finally {
      setState(() => _bookmarking = false);
    }
  }

  void _showSnack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: const Color(0xFF1A1A2E),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final article = widget.article;
    final hasSummary = (article.summary ?? '').trim().isNotEmpty;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: CustomScrollView(
        slivers: [
          // ── Collapsing hero image ──────────────────────────────────────
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: const Color(0xFF0A0E1A),
            elevation: 0,
            leading: Padding(
              padding: const EdgeInsets.all(6),
              child: CircleAvatar(
                backgroundColor: Colors.black45,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(6),
                child: CircleAvatar(
                  backgroundColor: Colors.black45,
                  child: _bookmarking
                      ? const SizedBox(
                          width: 18, height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white,
                          ),
                        )
                      : IconButton(
                          icon: Icon(
                            _bookmarked ? Icons.bookmark : Icons.bookmark_border,
                            color: _bookmarked ? const Color(0xFF4FC3F7) : Colors.white,
                            size: 20,
                          ),
                          onPressed: _toggleBookmark,
                        ),
                ),
              ),
              const SizedBox(width: 4),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    article.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFF1A0A2E),
                      child: const Icon(Icons.newspaper, size: 80, color: Colors.white24),
                    ),
                  ),
                  // gradient fade to background colour at bottom
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0xFF0A0E1A)],
                        stops: [0.5, 1.0],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Article content ────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Metadata chips ─────────────────────────────────────
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      if (article.newsSite.isNotEmpty)
                        _MetaChip(
                          icon: Icons.source_outlined,
                          label: article.newsSite,
                          color: const Color(0xFF4FC3F7),
                        ),
                      _MetaChip(
                        icon: Icons.calendar_today_outlined,
                        label: _formatDate(article.publishedAt),
                        color: Colors.white54,
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // ── Title ──────────────────────────────────────────────
                  Text(
                    article.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      height: 1.35,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── Divider ────────────────────────────────────────────
                  Container(
                    height: 1,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF4FC3F7), Color(0xFF7C4DFF), Colors.transparent],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── Summary ────────────────────────────────────────────
                  if (hasSummary) ...[
                    const Text(
                      'Summary',
                      style: TextStyle(
                        color: Color(0xFF4FC3F7),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      article.summary!.trim(),
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 15.5,
                        height: 1.65,
                      ),
                    ),
                    const SizedBox(height: 32),
                  ] else ...[
                    const Text(
                      'No summary available for this article.',
                      style: TextStyle(color: Colors.white38, fontSize: 15, fontStyle: FontStyle.italic),
                    ),
                    const SizedBox(height: 32),
                  ],

                  // ── Read Full Article button ───────────────────────────
                  if (article.url.isNotEmpty)
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF4FC3F7), Color(0xFF7C4DFF)],
                          ),
                        ),
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                          onPressed: () => html.window.open(article.url, '_blank'),
                          icon: const Icon(Icons.open_in_new, color: Colors.white, size: 18),
                          label: const Text(
                            'Read Full Article',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _MetaChip({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 5),
          Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
