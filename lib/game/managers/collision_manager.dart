import 'package:flame/components.dart';
import '../star_defender_game.dart';
import '../components/enemy.dart';
import '../components/bullet.dart';
import '../components/powerup.dart';

class CollisionManager {
  final StarDefenderGame game;

  CollisionManager(this.game);

  void checkCollisions() {
    // Player bullets vs enemies
    final playerBullets = game.children.whereType<PlayerBullet>().toList();
    final enemies = game.children.whereType<Enemy>().toList();

    for (var bullet in playerBullets) {
      for (var enemy in enemies) {
        if (_checkCollision(bullet, enemy)) {
          enemy.hit(1);
          bullet.removeFromParent();
          break;
        }
      }
    }

    // Enemy bullets vs player
    final enemyBullets = game.children.whereType<EnemyBullet>().toList();
    for (var bullet in enemyBullets) {
      if (_checkCollision(bullet, game.player)) {
        game.player.hit();
        bullet.removeFromParent();
      }
    }

    // Enemies vs player
    for (var enemy in enemies) {
      if (_checkCollision(enemy, game.player)) {
        game.player.hit();
        enemy.hit(999);
      }
    }

    // Powerups vs player
    final powerups = game.children.whereType<Powerup>().toList();
    for (var powerup in powerups) {
      if (_checkCollision(powerup, game.player)) {
        powerup.collect();
      }
    }
  }

  bool _checkCollision(PositionComponent a, PositionComponent b) {
    return a.position.x < b.position.x + b.size.x &&
        a.position.x + a.size.x > b.position.x &&
        a.position.y < b.position.y + b.size.y &&
        a.position.y + a.size.y > b.position.y;
  }
}