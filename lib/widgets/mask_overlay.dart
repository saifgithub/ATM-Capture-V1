import 'package:flutter/material.dart';

class RectMaskOverlay extends StatelessWidget {
  final double aspectRatio;
  const RectMaskOverlay({super.key, required this.aspectRatio});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final w = constraints.maxWidth;
      final h = constraints.maxHeight;
      double maskW = w * 0.9;
      double maskH = maskW / aspectRatio;
      if (maskH > h * 0.8) {
        maskH = h * 0.8;
        maskW = maskH * aspectRatio;
      }
      final left = (w - maskW) / 2;
      final top = (h - maskH) / 2;
      final rect = Rect.fromLTWH(left, top, maskW, maskH);
      return CustomPaint(
        size: Size(w, h),
        painter: _MaskPainter(rect),
      );
    });
  }
}

class _MaskPainter extends CustomPainter {
  final Rect rect;
  _MaskPainter(this.rect);

  @override
  void paint(Canvas canvas, Size size) {
    final overlay = Paint()..color = Colors.black54;
    final clear = Paint()..blendMode = BlendMode.clear;
    final layer = Rect.fromLTWH(0, 0, size.width, size.height);
    canvas.saveLayer(layer, Paint());
    canvas.drawRect(layer, overlay);
    canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(8)), clear);
    canvas.restore();
    final border = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..color = Colors.white;
    canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(8)), border);
  }

  @override
  bool shouldRepaint(covariant _MaskPainter oldDelegate) => rect != oldDelegate.rect;
}
