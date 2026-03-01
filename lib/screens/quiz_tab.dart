import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'video_screen.dart'; // 🔥 مهم عشان نوصل لمتغير watchedVideo

class QuizTab extends StatefulWidget {
  const QuizTab({super.key});

  @override
  State<QuizTab> createState() => _QuizTabState();
}

class _QuizTabState extends State<QuizTab> {
  int currentQuestion = 0;
  int score = 0;

  final AudioPlayer player = AudioPlayer();

  final List<Map<String, Object>> questions = [
    {
      "question": "في أي محافظة تقع مدينة البتراء؟",
      "answers": [
        {"text": "معان", "correct": true},
        {"text": "إربد", "correct": false},
        {"text": "الزرقاء", "correct": false},
        {"text": "العقبة", "correct": false},
      ]
    },
    {
      "question": "لماذا يُعتبر البحر الميت مميزًا سياحيًا؟",
      "answers": [
        {"text": "لملوحته العالية التي تساعد على الطفو", "correct": true},
        {"text": "لوجود غابات كثيفة", "correct": false},
        {"text": "لارتفاعه عن سطح البحر", "correct": false},
        {"text": "لوجود شلالات", "correct": false},
      ]
    },
    {
      "question": "بماذا يشتهر وادي رم؟",
      "answers": [
        {"text": "التكوينات الصخرية والصحراء", "correct": true},
        {"text": "المراكز التجارية", "correct": false},
        {"text": "الموانئ البحرية", "correct": false},
        {"text": "الغابات المطيرة", "correct": false},
      ]
    },
    {
      "question": "إلى أي عصر يعود المدرج الروماني في عمان؟",
      "answers": [
        {"text": "العصر الروماني", "correct": true},
        {"text": "العصر الحديث", "correct": false},
        {"text": "العصر العباسي", "correct": false},
        {"text": "العصر العثماني", "correct": false},
      ]
    },
    {
      "question": "أين تقع قلعة عمان؟",
      "answers": [
        {"text": "على أحد جبال العاصمة عمان", "correct": true},
        {"text": "في وادي رم", "correct": false},
        {"text": "قرب البحر الميت", "correct": false},
        {"text": "في العقبة", "correct": false},
      ]
    },
  ];

  void answerQuestion(bool isCorrect) async {
    if (isCorrect) {
      score++;
      await player.play(AssetSource('audio/correct.mp3'));
    } else {
      await player.play(AssetSource('audio/wrong.mp3'));
    }

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
      });
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("انتهى الاختبار 🎉"),
          content: Text("درجتك: $score من ${questions.length}"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  currentQuestion = 0;
                  score = 0;
                });
              },
              child: const Text("إعادة المحاولة"),
            )
          ],
        ),
      );
    }
  }

  @override
  void dispose() {
    player.dispose(); // 🔥 مهم عشان ما يصير memory leak
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!watchedVideo) {
      return const Directionality(
        textDirection: TextDirection.rtl,
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              "يجب مشاهدة الفيديو كاملاً قبل البدء بالاختبار 🎥",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    final question = questions[currentQuestion];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              question["question"] as String,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ...(question["answers"] as List<Map<String, Object>>)
                .map(
                  (answer) => Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ElevatedButton(
                      onPressed: () => answerQuestion(
                        answer["correct"] as bool,
                      ),
                      child: Text(answer["text"] as String),
                    ),
                  ),
                )
                .toList(),
          ],
        ),
      ),
    );
  }
}