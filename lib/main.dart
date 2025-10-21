import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const TugasPPBApp());
}

class TugasPPBApp extends StatelessWidget {
  const TugasPPBApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MediaScreen(),
    );
  }
}

class MediaScreen extends StatefulWidget {
  const MediaScreen({super.key});

  @override
  State<MediaScreen> createState() => _MediaScreenState();
}

class _MediaScreenState extends State<MediaScreen> {
  late VideoPlayerController _assetController;
  late VideoPlayerController _networkController;
  bool _isAssetPlaying = false;
  bool _isNetworkPlaying = false;

  @override
  void initState() {
    super.initState();

    // Video dari asset
    _assetController =
        VideoPlayerController.asset('assets/videos/rafayelvideo.mp4.mp4')
          ..initialize().then((_) {
            setState(() {});
          });

    // Video dari jaringan (contoh GitHub)
    _networkController = VideoPlayerController.networkUrl(
      Uri.parse('https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4'),
    )..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _assetController.dispose();
    _networkController.dispose();
    super.dispose();
  }

  Widget buildVideoSection(String title, VideoPlayerController controller, bool isPlaying, VoidCallback onPressed) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        AspectRatio(
          aspectRatio: controller.value.isInitialized
              ? controller.value.aspectRatio
              : 16 / 9,
          child: controller.value.isInitialized
              ? VideoPlayer(controller)
              : const Center(child: CircularProgressIndicator()),
        ),
        IconButton(
          icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
          onPressed: onPressed,
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget buildImageSection(String title, String imageUrl, {bool isNetwork = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        isNetwork
            ? Image.network(imageUrl)
            : Image.asset(imageUrl),
        const SizedBox(height: 24),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tugas PPB - Foto & Video')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            buildImageSection(
              "Gambar dari Assets",
              "assets/images/rafayel.jpg.jpg",
            ),
            buildImageSection(
              "Gambar dari Internet (Unsplash)",
              "https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d",
              isNetwork: true,
            ),
            buildVideoSection(
              "Video dari Assets",
              _assetController,
              _isAssetPlaying,
              () {
                setState(() {
                  _isAssetPlaying
                      ? _assetController.pause()
                      : _assetController.play();
                  _isAssetPlaying = !_isAssetPlaying;
                });
              },
            ),
            buildVideoSection(
              "Video dari Internet (GitHub)",
              _networkController,
              _isNetworkPlaying,
              () {
                setState(() {
                  _isNetworkPlaying
                      ? _networkController.pause()
                      : _networkController.play();
                  _isNetworkPlaying = !_isNetworkPlaying;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
