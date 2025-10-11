import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'dart:math';
import '../star_defender_game.dart';
import 'bullet.dart';
import '../managers/audio_manager.dart';

enum EnemyType { drone, zigzag, charger, boss }
enum AsteroidSize { small, medium, large }

class Enemy extends PositionComponent with HasGameRef<StarDefenderGame> {
  final EnemyType type;
  int health;
  final double speed;
  double shootTimer = 0;
  final Random random = Random();
  double moveTimer = 0;
  int moveDirection = 1;
  late AsteroidSize asteroidSize;
  late List<Vector2> asteroidShape;
  late double rotationSpeed;
  double currentRotation = 0;

  Enemy({
    required Vector2 position,
    required this.type,
    required this.health,
    required this.speed,
  }) : super(position: position, size: _getSizeForType(type)) {
    // Determine asteroid size based on enemy type
    asteroidSize = _getAsteroidSize(type);
    // Generate random asteroid shape
    asteroidShape = _generateAsteroidShape();
    // Random rotation speed
    rotationSpeed = (random.nextDouble() - 0.5) * 2;
  }

  static Vector2 _getSizeForType(EnemyType type) {
    switch (type) {
      case EnemyType.boss:
        return Vector2(100, 100); // Large asteroid
      case EnemyType.charger:
        return Vector2(50, 50); // Medium asteroid
      case EnemyType.zigzag:
        return Vector2(60, 60); // Medium-large asteroid
      default:
        return Vector2(35, 35); // Small asteroid
    }
  }

  AsteroidSize _getAsteroidSize(EnemyType type) {
    switch (type) {
      case EnemyType.boss:
        return AsteroidSize.large;
      case EnemyType.charger:
      case EnemyType.zigzag:
        return AsteroidSize.medium;
      default:
        return AsteroidSize.small;
    }
  }

  List<Vector2> _generateAsteroidShape() {
    // Generate random irregular polygon for asteroid shape
    final points = <Vector2>[];
    final numPoints = 8 + random.nextInt(4); // 8-11 points
    final centerX = size.x / 2;
    final centerY = size.y / 2;
    final baseRadius = size.x / 2;

    for (int i = 0; i < numPoints; i++) {
      final angle = (i / numPoints) * 2 * pi;
      final radiusVariation = 0.6 + random.nextDouble() * 0.4; // 60-100% of base radius
      final radius = baseRadius * radiusVariation;
      points.add(Vector2(
        centerX + cos(angle) * radius,
        centerY + sin(angle) * radius,
      ));
    }
    return points;
  }

  @override
  void render(Canvas canvas) {
    canvas.save();
    
    // Apply rotation
    canvas.translate(size.x / 2, size.y / 2);
    canvas.rotate(currentRotation);
    canvas.translate(-size.x / 2, -size.y / 2);
    
    // Draw asteroid shape
    final path = Path();
    if (asteroidShape.isNotEmpty) {
      path.moveTo(asteroidShape[0].x, asteroidShape[0].y);
      for (int i = 1; i < asteroidShape.length; i++) {
        path.lineTo(asteroidShape[i].x, asteroidShape[i].y);
      }
      path.close();
    }
    
    // Main asteroid color based on size
    final mainColor = _getColorForSize();
    final paint = Paint()
      ..color = mainColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, paint);
    
    // Add darker outline for depth
    final outlinePaint = Paint()
      ..color = mainColor.withOpacity(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    canvas.drawPath(path, outlinePaint);
    
    // Add some crater details for realism
    _drawCraters(canvas);
    
    canvas.restore();
  }

  void _drawCraters(Canvas canvas) {
    final craterPaint = Paint()
      ..color = Colors.black.withOpacity(0.3)
      ..style = PaintingStyle.fill;
    
    // Draw 2-4 random craters based on size
    final numCraters = asteroidSize == AsteroidSize.large ? 4 : 
                       asteroidSize == AsteroidSize.medium ? 3 : 2;
    
    for (int i = 0; i < numCraters; i++) {
      final craterX = size.x * (0.2 + random.nextDouble() * 0.6);
      final craterY = size.y * (0.2 + random.nextDouble() * 0.6);
      final craterRadius = size.x * (0.05 + random.nextDouble() * 0.1);
      canvas.drawCircle(Offset(craterX, craterY), craterRadius, craterPaint);
    }
  }

  Color _getColorForSize() {
    switch (asteroidSize) {
      case AsteroidSize.small:
        return const Color(0xFF8B7355); // Brown
      case AsteroidSize.medium:
        return const Color(0xFF696969); // Dark gray
      case AsteroidSize.large:
        return const Color(0xFF4A4A4A); // Darker gray
    }
  }

  Color _getColorForType() {
    // Keep for compatibility, but now using size-based colors
    return _getColorForSize();
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    moveTimer += dt;
    currentRotation += rotationSpeed * dt;
    
    // Movement based on type
    switch (type) {
      case EnemyType.drone:
        position.y += speed * dt;
        break;
      case EnemyType.zigzag:
        position.y += speed * dt;
        position.x += sin(moveTimer * 3) * 100 * dt;
        break;
      case EnemyType.charger:
        final playerPos = gameRef.player.position;
        final direction = (playerPos - position).normalized();
        position.add(direction * speed * dt);
        break;
      case EnemyType.boss:
        position.y += speed * dt * 0.3;
        position.x += cos(moveTimer) * 50 * dt;
        
        // Boss shoots
        shootTimer += dt;
        if (shootTimer >= 1.0) {
          shoot();
          shootTimer = 0;
        }
        break;
    }
    
    // Remove if off screen
    if (position.y > gameRef.size.y + 50 || 
        position.x < -50 || 
        position.x > gameRef.size.x + 50) {
      removeFromParent();
    }
  }

  void shoot() {
    final bullet = EnemyBullet(
      position: Vector2(position.x + size.x / 2, position.y + size.y),
    );
    gameRef.add(bullet);
  }

  void hit(int damage) {
    health -= damage;
    if (health <= 0) {
      destroy();
    }
  }

  void destroy() {
    gameRef.addScore(_getScoreForType());
    
    // Play explosion sound based on asteroid size
    switch (asteroidSize) {
      case AsteroidSize.small:
        AudioManager.playSmallExplosion();
        break;
      case AsteroidSize.medium:
        AudioManager.playMediumExplosion();
        break;
      case AsteroidSize.large:
        AudioManager.playLargeExplosion();
        break;
    }
    
    // Chance to drop powerup
    if (random.nextDouble() < 0.15) {
      gameRef.powerupManager.spawnPowerup(position + size / 2);
    }
    
    removeFromParent();
  }

  int _getScoreForType() {
    switch (type) {
      case EnemyType.drone:
        return 10;
      case EnemyType.zigzag:
        return 25;
      case EnemyType.charger:
        return 30;
      case EnemyType.boss:
        return 500;
    }
  }
}