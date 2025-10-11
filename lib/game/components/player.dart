import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../star_defender_game.dart';
import 'bullet.dart';
import '../../data/constants.dart';
import '../managers/audio_manager.dart';

class Player extends PositionComponent with HasGameRef<StarDefenderGame> {
  static const double speed = 300.0;
  static const double shootCooldown = 0.3;
  
  double shootTimer = 0;
  bool invincible = false;
  double invincibleTimer = 0;
  int fireRateLevel = 1;
  double currentCooldown = shootCooldown;

  Player({required Vector2 position}) : super(position: position, size: Vector2(50, 60));

  @override
  void render(Canvas canvas) {
    final baseColor = invincible && (invincibleTimer * 10).toInt() % 2 == 0 
        ? Colors.white.withAlpha(128)
        : const Color(0xFF00D9FF); // Cyan blue
    
    // Main body of spaceship (fuselage)
    final bodyPaint = Paint()
      ..color = baseColor
      ..style = PaintingStyle.fill;
    
    final bodyPath = Path()
      ..moveTo(size.x / 2, 0) // Nose
      ..lineTo(size.x * 0.7, size.y * 0.4) // Right side
      ..lineTo(size.x * 0.6, size.y * 0.7) // Right bottom
      ..lineTo(size.x / 2, size.y * 0.6) // Center bottom
      ..lineTo(size.x * 0.4, size.y * 0.7) // Left bottom
      ..lineTo(size.x * 0.3, size.y * 0.4) // Left side
      ..close();
    canvas.drawPath(bodyPath, bodyPaint);
    
    // Cockpit window
    final cockpitPaint = Paint()
      ..color = const Color(0xFF4DFFFF)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(size.x / 2, size.y * 0.25), size.x * 0.12, cockpitPaint);
    
    // Wings
    final wingPaint = Paint()
      ..color = baseColor.withOpacity(0.8)
      ..style = PaintingStyle.fill;
    
    // Left wing
    final leftWing = Path()
      ..moveTo(size.x * 0.3, size.y * 0.4)
      ..lineTo(0, size.y * 0.6)
      ..lineTo(size.x * 0.2, size.y * 0.65)
      ..lineTo(size.x * 0.35, size.y * 0.5)
      ..close();
    canvas.drawPath(leftWing, wingPaint);
    
    // Right wing
    final rightWing = Path()
      ..moveTo(size.x * 0.7, size.y * 0.4)
      ..lineTo(size.x, size.y * 0.6)
      ..lineTo(size.x * 0.8, size.y * 0.65)
      ..lineTo(size.x * 0.65, size.y * 0.5)
      ..close();
    canvas.drawPath(rightWing, wingPaint);
    
    // Engine thrusters (left and right)
    final thrustPaint = Paint()
      ..color = Colors.orange
      ..style = PaintingStyle.fill;
    
    // Left thruster
    canvas.drawCircle(Offset(size.x * 0.35, size.y * 0.7), 4, thrustPaint);
    final leftFlame = Path()
      ..moveTo(size.x * 0.35 - 3, size.y * 0.7)
      ..lineTo(size.x * 0.35, size.y * 0.85)
      ..lineTo(size.x * 0.35 + 3, size.y * 0.7)
      ..close();
    canvas.drawPath(leftFlame, Paint()..color = Colors.yellow);
    
    // Right thruster
    canvas.drawCircle(Offset(size.x * 0.65, size.y * 0.7), 4, thrustPaint);
    final rightFlame = Path()
      ..moveTo(size.x * 0.65 - 3, size.y * 0.7)
      ..lineTo(size.x * 0.65, size.y * 0.85)
      ..lineTo(size.x * 0.65 + 3, size.y * 0.7)
      ..close();
    canvas.drawPath(rightFlame, Paint()..color = Colors.yellow);
    
    // Add outline for definition
    final outlinePaint = Paint()
      ..color = Colors.white.withOpacity(0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawPath(bodyPath, outlinePaint);
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    // Update shooting
    shootTimer += dt;
    if (shootTimer >= currentCooldown) {
      shoot();
      shootTimer = 0;
    }
    
    // Update invincibility
    if (invincible) {
      invincibleTimer += dt;
      if (invincibleTimer >= GameConstants.invincibilityDuration) {
        invincible = false;
        invincibleTimer = 0;
      }
    }
  }

  void move(Vector2 delta) {
    position.add(delta);
    
    // Keep within bounds
    position.x = position.x.clamp(0, gameRef.size.x - size.x);
    position.y = position.y.clamp(0, gameRef.size.y - size.y);
  }

  void shoot() {
    final bullet = PlayerBullet(
      position: Vector2(position.x + size.x / 2 - 2, position.y),
    );
    gameRef.add(bullet);
    AudioManager.playLaserSound();
  }

  void hit() {
    if (!invincible) {
      gameRef.loseLife();
      respawn();
    }
  }

  void respawn() {
    invincible = true;
    invincibleTimer = 0;
  }

  void reset() {
    position = Vector2(gameRef.size.x / 2, gameRef.size.y * 0.8);
    invincible = false;
    invincibleTimer = 0;
  }

  void upgradeFireRate() {
    fireRateLevel++;
    currentCooldown = shootCooldown / fireRateLevel;
  }
}