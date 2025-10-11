import 'dart:math';
import 'package:flame/components.dart';
import '../star_defender_game.dart';
import '../components/powerup.dart';
import '../components/enemy.dart';
import '../components/player.dart';

class PowerupManager {
  final StarDefenderGame game;
  final Random random = Random();
  
  double shieldTimer = 0;
  double rapidFireTimer = 0;
  bool shieldActive = false;
  bool rapidFireActive = false;

  PowerupManager(this.game);

  void update(double dt) {
    if (shieldActive) {
      shieldTimer += dt;
      if (shieldTimer >= 5.0) {
        shieldActive = false;
        shieldTimer = 0;
        game.player.invincible = false;
      }
    }

    if (rapidFireActive) {
      rapidFireTimer += dt;
      if (rapidFireTimer >= 8.0) {
        rapidFireActive = false;
        rapidFireTimer = 0;
        game.player.currentCooldown = Player.shootCooldown;
      }
    }
  }

  void spawnPowerup(Vector2 position) {
    final types = PowerupType.values;
    final type = types[random.nextInt(types.length)];
    
    final powerup = Powerup(position: position, type: type);
    game.add(powerup);
  }

  void activatePowerup(PowerupType type) {
    switch (type) {
      case PowerupType.shield:
        shieldActive = true;
        shieldTimer = 0;
        game.player.invincible = true;
        break;
      case PowerupType.rapidFire:
        rapidFireActive = true;
        rapidFireTimer = 0;
        game.player.currentCooldown = Player.shootCooldown / 2;
        break;
      case PowerupType.extraLife:
        game.addLife();
        break;
      case PowerupType.magnet:
        // Simple implementation: attract nearby powerups
        break;
      case PowerupType.nuke:
        final enemies = game.children.whereType<Enemy>().toList();
        for (var enemy in enemies) {
          enemy.destroy();
        }
        break;
    }
  }

  void reset() {
    shieldTimer = 0;
    rapidFireTimer = 0;
    shieldActive = false;
    rapidFireActive = false;
  }
}