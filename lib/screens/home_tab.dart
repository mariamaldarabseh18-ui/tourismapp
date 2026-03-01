
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:record/record.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import "video_screen.dart";

class LatLngData {
  final double latitude;
  final double longitude;

  const LatLngData(this.latitude, this.longitude);
}

const Map<String, LatLngData> touristLocations = {
  "البتراء": LatLngData(30.3285, 35.4444),
  "وادي رم": LatLngData(29.5734, 35.4196),
  "البحر الميت": LatLngData(31.5590, 35.4732),
  "المدرج الروماني": LatLngData(31.9517, 35.9382),
  "قلعة عمان": LatLngData(31.9540, 35.9349),
};

class HomeTab extends StatefulWidget {
  final VoidCallback onGoToCareers;
  final VoidCallback onGoToQuiz;
  final VoidCallback onGoToRating;

  const HomeTab({
    super.key,
    required this.onGoToCareers,
    required this.onGoToQuiz,
    required this.onGoToRating,
  });

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {

  final AudioRecorder _recorder = AudioRecorder();
  bool _isRecording = false;
  String? _filePath;

  Future<void> _startRecording() async {
    if (await Permission.microphone.request().isGranted) {
      final dir = await getApplicationDocumentsDirectory();
      _filePath = "${dir.path}/audio.m4a";

      await _recorder.start(
        const RecordConfig(),
        path: _filePath!,
      );

      setState(() => _isRecording = true);
    }
  }

  Future<void> _stopRecording() async {
    await _recorder.stop();
    setState(() => _isRecording = false);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("تم حفظ التسجيل 🎤")),
    );
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw 'خدمة الموقع غير مفعلة، فعّلي GPS من الجهاز';
    }

    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw 'تم رفض إذن الموقع';
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw 'تم رفض الإذن نهائياً، فعّليه من إعدادات التطبيق';
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  Future<void> _calculateDistanceTo(String placeName) async {
    try {
      Position userPosition = await _determinePosition();

      final location = touristLocations[placeName];
      if (location == null) return;

      double distance = Geolocator.distanceBetween(
        userPosition.latitude,
        userPosition.longitude,
        location.latitude,
        location.longitude,
      );

      double distanceInKm = distance / 1000;

      if (!mounted) return;

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("المسافة إلى $placeName"),
          content: Text(
            "📍 $placeName\n\nالمسافة: ${distanceInKm.toStringAsFixed(2)} كم",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("إغلاق"),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 247, 249),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 248, 164, 171),
        onPressed: _isRecording ? _stopRecording : _startRecording,
        child: Icon(
          _isRecording ? Icons.stop : Icons.mic,
          color: Colors.black,
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          const SizedBox(height: 30),

          const Text(
            'اكتشف السياحة في الأردن 🇯🇴',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Container(
            height: 150,
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 253, 173, 177),
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: const Center(
              child: Text(
                'استكشف أجمل المعالم السياحية في الأردن\nوتعرّف على تاريخها وثقافتها',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),

          const SizedBox(height: 25),

          _buildButton('عرض المواقع السياحية',
              const Color.fromARGB(255, 252, 184, 184),
              Colors.black, widget.onGoToCareers),

          const SizedBox(height: 12),

          _buildButton('ابدأ الاختبار السياحي',
              const Color.fromARGB(255, 248, 177, 177),
              Colors.black, widget.onGoToQuiz),

          const SizedBox(height: 12),

          _buildButton(
              'فيديو تعريفي عن المواقع السياحية',
              const Color.fromARGB(255, 248, 164, 171),
              Colors.black, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const VideoScreen(),
              ),
            );
          }),

          const SizedBox(height: 12),

          _buildButton('قيّم التطبيق',
              const Color.fromARGB(255, 247, 166, 170),
              Colors.black, widget.onGoToRating),

          const SizedBox(height: 25),

          const Text(
            "📍 احسب المسافة إلى موقع:",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          ...touristLocations.keys.map((place) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _buildButton(
                place,
                const Color.fromARGB(255, 240, 150, 160),
                Colors.black,
                () => _calculateDistanceTo(place),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildButton(
      String text, Color bgColor, Color textColor, VoidCallback onPressed) {
    return SizedBox(
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: textColor,
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}