import 'dart:io';
import 'package:image/image.dart' as img;

const double kSharpnessThreshold = 500.0;

Future<double> analyzeSharpness(String imagePath) async {
  final bytes = await File(imagePath).readAsBytes();
  final decoded = img.decodeImage(bytes);
  if (decoded == null) return 0.0;
  final gray = img.grayscale(decoded);
  final lap = img.convolution(gray, [
    0, -1, 0,
    -1, 4, -1,
    0, -1, 0,
  ], div: 1);
  double sum = 0, sumSq = 0;
  final data = lap.getBytes();
  for (final v in data) {
    final d = v.toDouble();
    sum += d;
    sumSq += d * d;
  }
  final n = data.length.toDouble();
  final mean = sum / n;
  return (sumSq / n) - (mean * mean);
}
