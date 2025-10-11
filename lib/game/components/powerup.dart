import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../star_defender_game.dart';
import '../managers/audio_manager.dart';

enum PowerupType { shield, rapidFire, extraLife, magnet, nuke }

class Powerup extends PositionComponent with HasGameRef<StarDefenderGame> {
  final PowerupType type;
  static const double speed = 100.0;

  Powerup({
    required Vector2 position,
    required this.type,
  }) : super(position: position, size: Vector2(30, 30));

  @override
  void render(Canvas canvas) {
    final paint = Paint()..color = _getColorForType();
    
    // Draw powerup icon
    canvas.drawCircle(Offset(size.x / 2, size.y / 2), size.x / 2, paint);
    
    // Draw symbol
    final textPainter = TextPainter(
      text: TextSpan(
        text: _getSymbolForType(),
        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset(size.x / 2 - textPainter.width / 2, size.y / 2 - textPainter.height / 2));
  }

  Color _getColorForType() {
    switch (type) {
      case PowerupType.shield:
        return Colors.blue;
      case PowerupType.rapidFire:
        return Colors.orange;
      case PowerupType.extraLife:
        return Colors.green;
      case PowerupType.magnet:
        return Colors.yellow;
      case PowerupType.nuke:
        return Colors.red;
    }
  }

  String _getSymbolForType() {
    switch (type) {
      case PowerupType.shield:
        return 'S';
      case PowerupType.rapidFire:
        return 'R';
      case PowerupType.extraLife:
        return '+';
      case PowerupType.magnet:
        return 'M';
      case PowerupType.nuke:
        return 'N';
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.y += speed * dt;
    
    if (position.y > gameRef.size.y + 50) {
      removeFromParent();
    }
  }

  void collect() {
    AudioManager.playPowerupSound();
    gameRef.powerupManager.activatePowerup(type);
    removeFromParent();
  }
}