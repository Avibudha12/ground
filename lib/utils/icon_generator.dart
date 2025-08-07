import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class IconGenerator {
  static Future<void> generateAppIcon() async {
    // Create a canvas to draw the icon
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final size = const Size(1024, 1024); // High resolution for app icon

    // Background - light green with rounded shape
    final backgroundPaint = Paint()
      ..color = const Color(0xFF81C784) // Light green
      ..style = PaintingStyle.fill;

    // Draw rounded background
    final backgroundRect = Rect.fromLTWH(0, 0, size.width, size.height);
    canvas.drawRRect(
      RRect.fromRectAndRadius(backgroundRect, const Radius.circular(200)),
      backgroundPaint,
    );

    // Draw darker green accents on sides
    final accentPaint = Paint()
      ..color = const Color(0xFF4CAF50) // Darker green
      ..style = PaintingStyle.fill;

    // Left accent
    canvas.drawRect(
      Rect.fromLTWH(0, size.height * 0.3, size.width * 0.15, size.height * 0.4),
      accentPaint,
    );

    // Right accent
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.85, size.height * 0.3, size.width * 0.15,
          size.height * 0.4),
      accentPaint,
    );

    // Soccer ball
    final ballPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    final ballCenter = Offset(size.width * 0.7, size.height * 0.6);
    final ballRadius = size.width * 0.12;
    canvas.drawCircle(ballCenter, ballRadius, ballPaint);

    // Soccer ball pattern (simplified)
    final ballPatternPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    // Draw ball pattern lines
    canvas.drawCircle(ballCenter, ballRadius * 0.7, ballPatternPaint);
    canvas.drawCircle(ballCenter, ballRadius * 0.4, ballPatternPaint);

    // Soccer player (simplified stick figure)
    final playerPaint = Paint()
      ..color = const Color(0xFF2E7D32) // Dark green for player
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;

    final playerCenter = Offset(size.width * 0.4, size.height * 0.5);

    // Player head
    canvas.drawCircle(
      Offset(playerCenter.dx, playerCenter.dy - 80),
      30,
      playerPaint,
    );

    // Player body
    canvas.drawLine(
      Offset(playerCenter.dx, playerCenter.dy - 50),
      Offset(playerCenter.dx, playerCenter.dy + 20),
      playerPaint,
    );

    // Player arms
    canvas.drawLine(
      Offset(playerCenter.dx - 40, playerCenter.dy - 20),
      Offset(playerCenter.dx + 40, playerCenter.dy - 10),
      playerPaint,
    );

    // Player legs
    canvas.drawLine(
      Offset(playerCenter.dx, playerCenter.dy + 20),
      Offset(playerCenter.dx - 30, playerCenter.dy + 80),
      playerPaint,
    );
    canvas.drawLine(
      Offset(playerCenter.dx, playerCenter.dy + 20),
      Offset(playerCenter.dx + 20, playerCenter.dy + 60),
      playerPaint,
    );

    // Kicking leg
    canvas.drawLine(
      Offset(playerCenter.dx, playerCenter.dy + 20),
      Offset(playerCenter.dx + 50, playerCenter.dy + 40),
      playerPaint,
    );

    // Convert to image
    final picture = recorder.endRecording();
    final image = await picture.toImage(1024, 1024);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final bytes = byteData!.buffer.asUint8List();

    // Save the icon
    final file = File('assets/icon/app_icon.png');
    await file.writeAsBytes(bytes);

    print('App icon generated successfully!');
  }
}
