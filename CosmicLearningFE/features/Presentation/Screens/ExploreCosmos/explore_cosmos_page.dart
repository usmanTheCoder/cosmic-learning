import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cosmic_learning/features/Presentation/Screens/ExploreCosmos/youtube_api_service.dart';
import 'video_strip_api.dart';
import 'package:go_router/go_router.dart';

class ExploreCosmosPage extends StatefulWidget {
  const ExploreCosmosPage({super.key});

  @override
  State<ExploreCosmosPage> createState() => _ExploreCosmosPageState();
}

class _ExploreCosmosPageState extends State<ExploreCosmosPage> {
  final TextEditingController _searchController = TextEditingController();
  String searchQuery = "solar system";
  late Future<List<Map<String, String>>> _videos;
  bool isSearched = false;
  @override
  void initState() {
    super.initState();
    _videos = YoutubeApiService.fetchVideos(query: searchQuery);
  }

  void _searchVideos() {
    final query = _searchController.text.trim();
    if (query.isEmpty) return;

    setState(() {
      searchQuery = query;
      isSearched = true;
      _videos = YoutubeApiService.fetchVideos(query: query);
    });
  }

  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Search YouTube...",
                hintStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
                filled: true,
                fillColor: Colors.white.withOpacity(0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
                prefixIcon: const Icon(Icons.search, color: Colors.white),
              ),
              onSubmitted: (_) => _searchVideos(),
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: _searchVideos,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            child: const Text("Search",
            style: TextStyle(color: Colors.white,fontSize: 20),
            ),
          )
        ],
      ),
    );
  }

  Widget _videoSection(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            title,
            style: GoogleFonts.lato(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
       isSearched ? ClipRRect(
         borderRadius: BorderRadius.circular(10),
         child:  VideoStripApi(videosFuture: _videos),
       ): Center(
         child: Text("Search some thing to get the result",
         style: TextStyle(fontSize: 24,color: Colors.white),),

       )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.arrow_back,
              color: Colors.white,
              fontWeight: FontWeight.bold),
            onPressed: () => ctx.pop(),
          ),
        ),
        title: const Text("Explore Cosmos",
        style: TextStyle(color: Colors.white,fontSize: 25,
            fontWeight: FontWeight.bold),),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.blue.withOpacity(0.6),
                  Colors.purple.withOpacity(0.4),
                  Colors.black.withOpacity(0.5),
                ],
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _searchBar(),
                  const SizedBox(height: 12),
                  _videoSection("Search Results"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}