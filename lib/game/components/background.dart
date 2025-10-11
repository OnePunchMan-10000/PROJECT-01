import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'dart:math';
import '../star_defender_game.dart';

class ParallaxBackground extends Component with HasGameRef<StarDefenderGame> {
  final List<Star> stars = [];
  final Random random = Random();
  bool initialized = false;

  @override
  Future<void> onLoad() async {
    // Stars will be initialized in first render when we have game size
  }

  void _initializeStars() {
    if (initialized) return;
    initialized = true;
    
    stars.clear();
    // Increased from 100 to 200 stars for a richer space feel
    for (int i = 0; i < 200; i++) {
      stars.add(Star(
        x: random.nextDouble() * gameRef.size.x,
        y: random.nextDouble() * gameRef.size.y,
        speed: random.nextDouble() * 50 + 20,
        size: random.nextDouble() * 3 + 0.5, // Varied sizes from 0.5 to 3.5
        brightness: 0.3 + random.nextDouble() * 0.7, // Varied brightness
      ));
    }
  }

  @override
  void update(double dt) {
    if (!initialized && gameRef.size.x > 0) {
      _initializeStars();
    }
    
    for (var star in stars) {
      star.y += star.speed * dt;
      if (star.y > gameRef.size.y) {
        star.y = 0;
        star.x = random.nextDouble() * gameRef.size.x;
      }
    }
  }

  @override
  void render(Canvas canvas) {
    if (!initialized && gameRef.size.x > 0) {
      _initializeStars();
    }
    
    // Background gradient - deeper space colors
    final rect = Rect.fromLTWH(0, 0, gameRef.size.x, gameRef.size.y);
    final gradient = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFF000814), // Very dark blue
        Color(0xFF001D3D), // Dark blue
        Color(0xFF003566), // Medium dark blue
      ],
    );
    canvas.drawRect(rect, Paint()..shader = gradient.createShader(rect));
    
    // Draw stars with varied brightness
    for (var star in stars) {
      final paint = Paint()
        ..color = Colors.white.withOpacity(star.brightness);
      canvas.drawCircle(Offset(star.x, star.y), star.size, paint);
      
      // Add a subtle glow to larger stars
      if (star.size > 2.5) {
        final glowPaint = Paint()
          ..color = Colors.white.withOpacity(star.brightness * 0.2)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);
        canvas.drawCircle(Offset(star.x, star.y), star.size * 1.5, glowPaint);
      }
    }
  }
}

class Star {
  double x;
  double y;
  double speed;
  double size;
  double brightness;

  Star({
    required this.x, 
    required this.y, 
    required this.speed, 
    required this.size,
    this.brightness = 1.0,
  });
}