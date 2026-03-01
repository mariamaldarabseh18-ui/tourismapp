import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class RatingTab extends StatefulWidget {
  const RatingTab({super.key});

  @override
  State<RatingTab> createState() => _RatingTabState();
}

class _RatingTabState extends State<RatingTab> {
  int rating = 0;

  final AudioPlayer player = AudioPlayer();

  void setRating(int value) {
    setState(() {
      rating = value;
    });
  }

  Future<void> submitRating() async {
    if (rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("الرجاء اختيار عدد النجوم أولاً ⭐")),
      );
      return;
    }

    // 🔊 تشغيل الصوت فقط إذا التقييم 4 أو 5
    if (rating >= 4) {
      await player.play(AssetSource('audio/clap.mp3'));
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("شكراً لتقييمك! 🎉"),
        content: Text("لقد قيمت التطبيق $rating من 5 نجوم."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                rating = 0;
              });
            },
            child: const Text("حسناً"),
          )
        ],
      ),
    );
  }

  Widget buildStar(int index) {
    return IconButton(
      icon: Icon(
        index <= rating ? Icons.star : Icons.star_border,
        color: Colors.amber,
        size: 40,
      ),
      onPressed: () => setRating(index),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "قيم تجربتك مع التطبيق والوظائف",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) => buildStar(index + 1)),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: submitRating,
              child: const Text("إرسال التقييم"),
            ),
          ],
        ),
      ),
    );
  }
}