
import 'package:flutter/material.dart';
import 'package:record/record.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';

class MicPage extends StatefulWidget {
  const MicPage({super.key});

  @override
  State<MicPage> createState() => _MicPageState();
}

class _MicPageState extends State<MicPage> {
  final AudioRecorder _audioRecorder = AudioRecorder();
  bool _isRecording = false;
  String? _filePath;

  Future<void> _startRecording() async {
    if (await Permission.microphone.request().isGranted) {
      final dir = await getApplicationDocumentsDirectory();
      _filePath = '${dir.path}/audio.m4a';

      await _audioRecorder.start(
        const RecordConfig(),
        path: _filePath!,
      );

      setState(() => _isRecording = true);
    }
  }

  Future<void> _stopRecording() async {
    await _audioRecorder.stop();
    setState(() => _isRecording = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("تم حفظ التسجيل 🎤")),
    );
  }

  @override
  void dispose() {
    _audioRecorder.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("تسجيل صوت")),
      body: Center(
        child: ElevatedButton(
          onPressed: _isRecording ? _stopRecording : _startRecording,
          child: Text(_isRecording ? "إيقاف التسجيل" : "بدء التسجيل"),
        ),
      ),
    );
  }
}