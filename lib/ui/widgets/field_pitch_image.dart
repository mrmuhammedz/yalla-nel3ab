import 'package:flutter/material.dart';
import 'package:yalla_nel3ab/models/field_dm.dart';
import 'package:yalla_nel3ab/models/sport_dm.dart';

String fieldHeroTag(FieldDm field, String sourceScreen) =>
    '$sourceScreen-field-image-${field.name}';

class FieldPitchImage extends StatelessWidget {
  final FieldDm field;
  final double borderRadius;

  const FieldPitchImage({
    super.key,
    required this.field,
    this.borderRadius = 0,
  });

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(borderRadius),
    child: CustomPaint(
      painter: _PitchPainter(field.kind),
      child: const SizedBox.expand(),
    ),
  );
}

class _PitchPainter extends CustomPainter {
  const _PitchPainter(this.kind);
  final Sports kind;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    final isFootball = kind == Sports.football;
    final colors = isFootball
        ? const [Color(0xFF244D28), Color(0xFF102C18)]
        : const [Color(0xFF20545B), Color(0xFF102D32)];

    canvas.drawRect(
      bounds,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ).createShader(bounds),
    );

    final linePaint = Paint()
      ..color = const Color(0xB3B9C6B5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final field = Rect.fromLTWH(
      size.width * .1,
      size.height * .08,
      size.width * .8,
      size.height * .84,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(field, const Radius.circular(5)),
      linePaint,
    );

    if (isFootball) {
      canvas.drawLine(
        Offset(size.width / 2, field.top),
        Offset(size.width / 2, field.bottom),
        linePaint,
      );
      canvas.drawCircle(
        Offset(size.width / 2, size.height / 2),
        size.height * .16,
        linePaint,
      );
    } else {
      canvas.drawLine(
        Offset(size.width * .35, field.top),
        Offset(size.width * .35, field.bottom),
        linePaint,
      );
      canvas.drawLine(
        Offset(size.width * .65, field.top),
        Offset(size.width * .65, field.bottom),
        linePaint,
      );
      canvas.drawLine(
        Offset(field.left, size.height / 2),
        Offset(field.right, size.height / 2),
        linePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _PitchPainter oldDelegate) =>
      oldDelegate.kind != kind;
}
