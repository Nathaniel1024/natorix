import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../network/http_client_service.dart';

class NatorixMascot extends StatelessWidget {
  const NatorixMascot({
    super.key,
    required this.state,
    this.size = 148,
    this.animate = true,
    this.showTagline = true,
  });

  final RequestMoodState state;
  final double size;
  final bool animate;
  final bool showTagline;

  String get tagline {
    return switch (state) {
      RequestMoodState.idle => 'Ready to inspect endpoints',
      RequestMoodState.loading => 'Dispatching packet...',
      RequestMoodState.success => '200 OK — Clean response',
      RequestMoodState.clientError => 'Check your query, payload, or auth',
      RequestMoodState.serverError => '5xx — Upstream server stumbled',
    };
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TweenAnimationBuilder<double>(
          duration: animate ? const Duration(milliseconds: 950) : Duration.zero,
          tween: Tween<double>(begin: 0, end: state == RequestMoodState.loading ? 1 : 0),
          builder: (context, value, _) {
            return CustomPaint(
              size: Size.square(size),
              painter: _NatorixMascotPainter(
                state: state,
                primary: primary,
                animationValue: value,
              ),
            );
          },
        ),
        if (showTagline) ...[
          const SizedBox(height: 8),
          Text(
            tagline,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ],
    );
  }
}

class NatorixStatusBanner extends StatelessWidget {
  const NatorixStatusBanner({
    super.key,
    required this.state,
    required this.result,
  });

  final RequestMoodState state;
  final NetworkExecutionResult? result;

  @override
  Widget build(BuildContext context) {
    final mascot = _NatorixStateIcon(state: state);
    final tagline = NatorixMascot(state: state).tagline;

    return SizedBox(
      height: 76,
      child: Row(
        children: [
          mascot,
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    Chip(label: Text('${result?.statusCode ?? '--'} ${result?.statusText ?? ''}')),
                    if (result != null) Chip(label: Text('${result!.latencyMs} ms')),
                    if (result != null)
                      Chip(label: Text('${(result!.responseSizeBytes / 1024).toStringAsFixed(2)} KB')),
                  ],
                ),
                Text(
                  tagline,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NatorixStateIcon extends StatelessWidget {
  const _NatorixStateIcon({required this.state});

  final RequestMoodState state;

  @override
  Widget build(BuildContext context) {
    final asset = switch (state) {
      RequestMoodState.success => 'assets/icon/success.png',
      RequestMoodState.clientError || RequestMoodState.serverError => 'assets/icon/error.png',
      RequestMoodState.idle || RequestMoodState.loading => 'assets/icon/loading.png',
    };

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(
        asset,
        width: 62,
        height: 62,
        fit: BoxFit.cover,
      ),
    );
  }
}

class _NatorixMascotPainter extends CustomPainter {
  _NatorixMascotPainter({
    required this.state,
    required this.primary,
    required this.animationValue,
  });

  final RequestMoodState state;
  final Color primary;
  final double animationValue;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final headRadius = size.width * 0.34;

    final headPaint = Paint()
      ..color = ThemeData.estimateBrightnessForColor(primary) == Brightness.dark
          ? const Color(0xFFF0F3F7)
          : const Color(0xFF1E2235);

    final plumagePaint = Paint()..color = primary.withValues(alpha: 0.22);
    final glassesPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..color = primary;

    final beakPaint = Paint()..color = const Color(0xFFDEC25C);

    canvas.drawCircle(center, headRadius, headPaint);

    final leftBrow = Path()
      ..moveTo(center.dx - headRadius * 0.9, center.dy - headRadius * 0.8)
      ..lineTo(center.dx - headRadius * 0.3, center.dy - headRadius * 1.3)
      ..lineTo(center.dx - headRadius * 0.1, center.dy - headRadius * 0.6)
      ..close();

    final rightBrow = Path()
      ..moveTo(center.dx + headRadius * 0.9, center.dy - headRadius * 0.8)
      ..lineTo(center.dx + headRadius * 0.3, center.dy - headRadius * 1.3)
      ..lineTo(center.dx + headRadius * 0.1, center.dy - headRadius * 0.6)
      ..close();

    canvas.drawPath(leftBrow, plumagePaint);
    canvas.drawPath(rightBrow, plumagePaint);

    final lensY = center.dy - headRadius * 0.1;
    final leftLensRect = Rect.fromCenter(
      center: Offset(center.dx - headRadius * 0.45, lensY),
      width: headRadius * 0.58,
      height: headRadius * 0.5,
    );
    final rightLensRect = Rect.fromCenter(
      center: Offset(center.dx + headRadius * 0.45, lensY),
      width: headRadius * 0.58,
      height: headRadius * 0.5,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(leftLensRect, const Radius.circular(8)),
      glassesPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rightLensRect, const Radius.circular(8)),
      glassesPaint,
    );

    _drawBraces(canvas, leftLensRect, rightLensRect, glassesPaint);
    _drawEyes(canvas, leftLensRect, rightLensRect);

    final beak = Path()
      ..moveTo(center.dx, center.dy + headRadius * 0.02)
      ..lineTo(center.dx - headRadius * 0.16, center.dy + headRadius * 0.33)
      ..lineTo(center.dx + headRadius * 0.16, center.dy + headRadius * 0.33)
      ..close();

    canvas.drawPath(beak, beakPaint);
  }

  void _drawBraces(Canvas canvas, Rect leftLens, Rect rightLens, Paint paint) {
    final tpLeft = TextPainter(
      text: TextSpan(text: '{', style: TextStyle(color: paint.color, fontSize: leftLens.height * 0.7)),
      textDirection: TextDirection.ltr,
    )..layout();

    final tpRight = TextPainter(
      text:
          TextSpan(text: '}', style: TextStyle(color: paint.color, fontSize: rightLens.height * 0.7)),
      textDirection: TextDirection.ltr,
    )..layout();

    tpLeft.paint(
      canvas,
      Offset(leftLens.center.dx - tpLeft.width / 2, leftLens.top + leftLens.height * 0.12),
    );
    tpRight.paint(
      canvas,
      Offset(rightLens.center.dx - tpRight.width / 2, rightLens.top + rightLens.height * 0.12),
    );
  }

  void _drawEyes(Canvas canvas, Rect leftLens, Rect rightLens) {
    final eyePaint = Paint()
      ..color = state == RequestMoodState.serverError ? const Color(0xFFB00020) : Colors.black87
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    switch (state) {
      case RequestMoodState.idle:
        canvas.drawOval(
          Rect.fromCenter(center: leftLens.center, width: 8, height: 11),
          eyePaint..style = PaintingStyle.fill,
        );
        canvas.drawOval(
          Rect.fromCenter(center: rightLens.center, width: 8, height: 11),
          eyePaint,
        );
      case RequestMoodState.loading:
        final pulse = 1 + math.sin(animationValue * math.pi * 2) * 0.2;
        canvas.drawLine(
          Offset(leftLens.center.dx - 8 * pulse, leftLens.center.dy),
          Offset(leftLens.center.dx + 8 * pulse, leftLens.center.dy),
          eyePaint,
        );
        canvas.drawLine(
          Offset(rightLens.center.dx - 8 * pulse, rightLens.center.dy),
          Offset(rightLens.center.dx + 8 * pulse, rightLens.center.dy),
          eyePaint,
        );
      case RequestMoodState.success:
        canvas.drawArc(
          Rect.fromCenter(center: leftLens.center, width: 16, height: 12),
          math.pi * 0.1,
          math.pi * 0.8,
          false,
          eyePaint,
        );
        canvas.drawArc(
          Rect.fromCenter(center: rightLens.center, width: 16, height: 12),
          math.pi * 0.1,
          math.pi * 0.8,
          false,
          eyePaint,
        );
      case RequestMoodState.clientError:
        canvas.drawLine(
          Offset(leftLens.center.dx - 7, leftLens.center.dy - 4),
          Offset(leftLens.center.dx + 7, leftLens.center.dy + 4),
          eyePaint,
        );
        canvas.drawLine(
          Offset(rightLens.center.dx - 7, rightLens.center.dy + 4),
          Offset(rightLens.center.dx + 7, rightLens.center.dy - 4),
          eyePaint,
        );
      case RequestMoodState.serverError:
        _drawSpiral(canvas, leftLens.center, eyePaint);
        _drawSpiral(canvas, rightLens.center, eyePaint);
    }
  }

  void _drawSpiral(Canvas canvas, Offset c, Paint p) {
    final path = Path()..moveTo(c.dx, c.dy);
    for (double a = 0; a < math.pi * 4; a += 0.2) {
      final r = a * 0.6;
      path.lineTo(c.dx + math.cos(a) * r, c.dy + math.sin(a) * r);
    }
    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(covariant _NatorixMascotPainter oldDelegate) {
    return oldDelegate.state != state ||
        oldDelegate.primary != primary ||
        oldDelegate.animationValue != animationValue;
  }
}
