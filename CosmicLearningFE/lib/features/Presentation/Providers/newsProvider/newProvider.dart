import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/Services/newsService/newsService.dart';


final newsServiceProvider = Provider((ref) => NewsService());

final allNewsProvider = FutureProvider((ref) {
  return ref.read(newsServiceProvider).fetchArticles("");
});

final humanNewsProvider = FutureProvider((ref) {
  return ref.read(newsServiceProvider).fetchArticles("human");
});

final earthNewsProvider = FutureProvider((ref) {
  return ref.read(newsServiceProvider).fetchArticles("earth");
});

final solarNewsProvider = FutureProvider((ref) {
  return ref.read(newsServiceProvider).fetchArticles("solar");
});