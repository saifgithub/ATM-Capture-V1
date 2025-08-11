import 'dart:io';
import 'dart:typed_data';

Future<Uint8List> embedTimestamp(String imagePath) async {
  final bytes = await File(imagePath).readAsBytes();
  return Uint8List.fromList(bytes);
}
