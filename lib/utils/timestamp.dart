import 'dart:io';
import 'dart:typed_data';
import 'package:image/image.dart' as img;

Future<Uint8List> embedTimestamp(String imagePath) async {
  final now = DateTime.now();
  final ts = '${now.year.toString().padLeft(4,'0')}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')} '
      '${now.hour.toString().padLeft(2,'0')}:${now.minute.toString().padLeft(2,'0')}:${now.second.toString().padLeft(2,'0')}';
  final bytes = await File(imagePath).readAsBytes();
  final decoded = img.decodeImage(bytes);
  if (decoded == null) return bytes;
  final font = img.arial_24;
  img.drawString(decoded, ts, font: font, x: decoded.width - (ts.length * 12) - 12, y: decoded.height - 36, color: img.getColor(255, 255, 255, 180));
  final out = img.encodeJpg(decoded);
  return Uint8List.fromList(out);
}
