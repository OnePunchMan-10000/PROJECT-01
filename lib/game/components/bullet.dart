import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../star_defender_game.dart';

class Bullet extends PositionComponent with HasGameRef<StarDefenderGame> {
  final double speed;
  final int damage;

  Bullet({
    required Vector2 position,
    required this.speed,
    this.damage = 1,
  }) : super(position: position, size: Vector2(4, 12));

  @override
  void update(double dt) {
    super.update(dt);
    position.y += speed * dt;
    
    if (position.y < -20 || position.y > gameRef.size.y + 20) {
      removeFromParent();
    }
  }
}

class PlayerBullet extends Bullet {
  PlayerBullet({required Vector2 position})
      : super(position: position, speed: -500);

  @override
  void render(Canvas canvas) {
    final paint = Paint()..color = Colors.cyan;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.x, size.y), paint);
  }
}

class EnemyBullet extends Bullet {
  EnemyBullet({required Vector2 position})
      : super(position: position, speed: 300);

  @override
  void render(Canvas canvas) {
    final paint = Paint()..color = Colors.red;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.x, size.y), paint);
  }
}