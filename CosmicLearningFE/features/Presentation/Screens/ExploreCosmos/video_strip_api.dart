import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'youtube_api_service.dart';

class VideoStripApi extends StatelessWidget {
  final Future<List<Map<String, String>>> videosFuture;
  const VideoStripApi({super.key, required this.videosFuture});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 900,
      child: FutureBuilder<List<Map<String, String>>>(
        future: videosFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Failed to load videos.\n${snapshot.error}",
                style: const TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),
            );
          }

          final videos = snapshot.data ?? [];

          if (videos.isEmpty) {
            return const Center(
              child: Text(
                "No videos found",
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return ListView.builder(
            scrollDirection: Axis.vertical,
            itemCount: videos.length,
            itemBuilder: (_, i) {
              final video = videos[i];

              return GestureDetector(
                onTap: video["videoId"]!.isNotEmpty
                    ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => VideoPlayerScreen(
                          videoId: video["videoId"]!),
                    ),
                  );
                }
                    : null,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 500,
                          child: Image.network(
                            video["thumbnail"]!,
                            width: 200,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.grey[800],
                                width: 200,
                                height: 120,
                                child: const Center(
                                  child: Icon(Icons.broken_image,
                                      color: Colors.white, size: 40),
                                ),
                              );
                            },
                          ),
                        ),
                        const Icon(Icons.play_circle_fill,
                            color: Colors.white, size: 50),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class VideoPlayerScreen extends StatefulWidget {
  final String videoId;
  const VideoPlayerScreen({super.key, required this.videoId});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
      appBar: AppBar(

        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: (){
          Navigator.pop(context);
        },
        icon: Icon(Icons.arrow_back,color: Colors.white,)
        ),
        title:  Text("YouTube Player",
        style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: YoutubePlayer(
          controller: _controller,
          showVideoProgressIndicator: true,
        ),
      ),
    );
  }
}