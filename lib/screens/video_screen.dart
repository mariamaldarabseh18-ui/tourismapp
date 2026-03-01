import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

bool watchedVideo = false; // 🔥 متغير عام للتحقق من مشاهدة الفيديو

class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key});

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();

    // 1️⃣ إنشاء الكنترولر
    _controller = VideoPlayerController.asset('assets/videos/intro.mp4');

    // 2️⃣ تهيئة الفيديو
    _controller.initialize().then((_) {
      if (!mounted) return;
      setState(() {});
    });

    // 🔥 التحقق من انتهاء الفيديو بالكامل
    _controller.addListener(() {
      if (_controller.value.isInitialized &&
          _controller.value.position >= _controller.value.duration &&
          !_controller.value.isPlaying) {
        watchedVideo = true;
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('فيديو تعريفي'), centerTitle: true),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'فيديو تعريفي عن المواقع السياحية في الاردن',
                textAlign: TextAlign.right,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              Container(
                height: 230,
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: _controller.value.isInitialized
                    ? Stack(
                        alignment: Alignment.center,
                        children: [
                          AspectRatio(
                            aspectRatio: _controller.value.aspectRatio,
                            child: VideoPlayer(_controller),
                          ),
                          IconButton(
                            iconSize: 56,
                            color: Colors.white,
                            icon: Icon(
                              _controller.value.isPlaying
                                  ? Icons.pause
                                  : Icons.play_arrow,
                            ),
                            onPressed: () {
                              setState(() {
                                _controller.value.isPlaying
                                    ? _controller.pause()
                                    : _controller.play();
                              });
                            },
                          ),
                        ],
                      )
                    : const Center(child: CircularProgressIndicator()),
              ),

              const SizedBox(height: 16),
              const Text(
                'اضغطي على زر التشغيل داخل الفيديو لبدء العرض.',
                textAlign: TextAlign.right,
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }
}