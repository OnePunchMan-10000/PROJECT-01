import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../star_defender_game.dart';

class HUD extends PositionComponent with HasGameRef<StarDefenderGame> {
  HUD(StarDefenderGame game) : super(priority: 100);

  @override
  void render(Canvas canvas) {
    final textStyle = const TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    );

    // Score
    var textPainter = TextPainter(
      text: TextSpan(text: 'Score: ${gameRef.score}', style: textStyle),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(canvas, const Offset(10, 10));

    // Lives
    textPainter = TextPainter(
      text: TextSpan(text: 'Lives: ${gameRef.lives}', style: textStyle),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset(gameRef.size.x - textPainter.width - 10, 10));

    // Level
    textPainter = TextPainter(
      text: TextSpan(text: 'Level: ${gameRef.level}', style: textStyle),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset(gameRef.size.x / 2 - textPainter.width / 2, 10));
  }
}