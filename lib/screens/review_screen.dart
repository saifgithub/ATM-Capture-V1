import 'dart:io';
import 'package:flutter/material.dart';
import '../utils/sharpness.dart';
import '../utils/timestamp.dart';

class ReviewScreen extends StatefulWidget {
  final String imagePath;
  const ReviewScreen({super.key, required this.imagePath});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  double? sharpness;

  @override
  void initState() {
    super.initState();
    analyzeSharpness(widget.imagePath).then((v) => setState(() => sharpness = v));
  }

  @override
  Widget build(BuildContext context) {
    final isBlurry = sharpness != null && sharpness! < kSharpnessThreshold;
    return Scaffold(
      appBar: AppBar(title: const Text('Review')),
      body: Column(
        children: [
          Expanded(child: Image.file(File(widget.imagePath))),
          if (sharpness != null)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(isBlurry ? 'Image may be blurry. Consider Retake.' : 'Looks sharp.', style: TextStyle(color: isBlurry ? Colors.orange : Colors.green)),
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Retake')),
              ElevatedButton(
                  onPressed: () async {
                    final bytes = await embedTimestamp(widget.imagePath);
                    final f = File(widget.imagePath)..writeAsBytesSync(bytes);
                    if (context.mounted) Navigator.pop(context, f.path);
                  },
                  child: const Text('Save')),
            ],
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
