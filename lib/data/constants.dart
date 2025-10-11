import 'package:flutter/material.dart';

/// Game constants and configuration values
class GameConstants {
  // Screen dimensions (will be set at runtime)
  static double screenWidth = 0;
  static double screenHeight = 0;
  
  // Player constants
  static const double playerSpeed = 300.0;
  static const double playerSize = 50.0;
  static const int playerMaxLives = 3;
  static const double playerFireRate = 0.2; // seconds between shots
  
  // Bullet constants
  static const double bulletSpeed = 500.0;
  static const double bulletWidth = 4.0;
  static const double bulletHeight = 15.0;
  static const Color bulletColor = Colors.cyan;
  
  // Enemy constants
  static const double enemyDroneSpeed = 100.0;
  static const double enemyDroneSize = 40.0;
  static const int enemyDroneHealth = 1;
  static const int enemyDroneScore = 10;
  
  static const double enemyZigzagSpeed = 150.0;
  static const double enemyZigzagSize = 45.0;
  static const int enemyZigzagHealth = 2;
  static const int enemyZigzagScore = 20;
  
  static const double enemyChargerSpeed = 200.0;
  static const double enemyChargerSize = 50.0;
  static const int enemyChargerHealth = 3;
  static const int enemyChargerScore = 30;
  
  static const double enemyBossSpeed = 50.0;
  static const double enemyBossSize = 100.0;
  static const int enemyBossHealth = 50;
  static const int enemyBossScore = 500;
  
  // Power-up constants
  static const double powerUpSpeed = 100.0;
  static const double powerUpSize = 30.0;
  static const double powerUpDuration = 5.0; // seconds
  static const double powerUpSpawnChance = 0.15; // 15% chance
  
  // Level constants
  static const int enemiesPerLevel = 20;
  static const int bossLevel = 5; // Boss appears every 5 levels
  static const double difficultyMultiplier = 1.2;
  
  // Colors
  static const Color playerColor = Colors.blue;
  static const Color enemyDroneColor = Colors.red;
  static const Color enemyZigzagColor = Colors.orange;
  static const Color enemyChargerColor = Colors.purple;
  static const Color enemyBossColor = Colors.deepOrange;
  
  static const Color powerUpShieldColor = Colors.cyan;
  static const Color powerUpRapidFireColor = Colors.yellow;
  static const Color powerUpExtraLifeColor = Colors.green;
  static const Color powerUpMagnetColor = Colors.pink;
  static const Color powerUpNukeColor = Colors.red;
  
  // Background
  static const int starCount = 100;
  static const double starSpeed = 50.0;
  
  // Additional constants
  static const double invincibilityDuration = 2.0;
  static const int baseHealth = 3;
  static const double baseBulletSpeed = 500.0;
  static const double baseEnemySpeed = 100.0;
}

/// Enum for enemy types
enum EnemyType {
  drone,
  zigzag,
  charger,
  boss,
}

/// Enum for power-up types
enum PowerUpType {
  shield,
  rapidFire,
  extraLife,
  magnet,
  nuke,
}