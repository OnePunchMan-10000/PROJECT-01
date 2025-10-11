import 'dart:math';
import '../star_defender_game.dart';
import '../components/enemy.dart';
import 'package:flame/components.dart';

class LevelManager {
  final StarDefenderGame game;
  double spawnTimer = 0;
  double spawnInterval = 2.0;
  int enemiesSpawned = 0;
  int enemiesPerLevel = 20;
  final Random random = Random();

  LevelManager(this.game);

  void startLevel(int level) {
    enemiesSpawned = 0;
    enemiesPerLevel = 10 + (level * 5);
    spawnInterval = max(0.5, 2.0 - (level * 0.1));
  }

  void update(double dt) {
    if (enemiesSpawned >= enemiesPerLevel) {
      // Check if all enemies defeated
      if (game.children.whereType<Enemy>().isEmpty) {
        game.nextLevel();
      }
      return;
    }

    spawnTimer += dt;
    if (spawnTimer >= spawnInterval) {
      spawnEnemy();
      spawnTimer = 0;
    }
  }

  void spawnEnemy() {
    final level = game.level;
    EnemyType type;
    int health;
    double speed;

    // Boss every 5 levels
    if (level % 5 == 0 && enemiesSpawned == enemiesPerLevel - 1) {
      type = EnemyType.boss;
      health = 50 + (level * 5);
      speed = 30;
    } else {
      final roll = random.nextDouble();
      if (level < 5) {
        type = EnemyType.drone;
        health = 1;
        speed = 100;
      } else if (roll < 0.5) {
        type = EnemyType.drone;
        health = 1 + (level ~/ 5);
        speed = 100 + (level * 5);
      } else if (roll < 0.8) {
        type = EnemyType.zigzag;
        health = 2 + (level ~/ 3);
        speed = 120 + (level * 5);
      } else {
        type = EnemyType.charger;
        health = 3 + (level ~/ 3);
        speed = 150 + (level * 5);
      }
    }

    final x = random.nextDouble() * (game.size.x - 50);
    final enemy = Enemy(
      position: Vector2(x, -50),
      type: type,
      health: health,
      speed: speed.toDouble(),
    );

    game.add(enemy);
    enemiesSpawned++;
  }
}