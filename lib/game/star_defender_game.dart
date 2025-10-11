import 'package:flame/game.dart';
import 'package:flame/events.dart';
import 'components/player.dart';
import 'components/enemy.dart';
import 'components/bullet.dart';
import 'components/powerup.dart';
import 'components/background.dart';
import 'managers/level_manager.dart';
import 'managers/collision_manager.dart';
import 'managers/powerup_manager.dart';
import 'managers/audio_manager.dart';
import 'ui/hud.dart';

class StarDefenderGame extends FlameGame with PanDetector, TapDetector {
  late Player player;
  late LevelManager levelManager;
  late CollisionManager collisionManager;
  late PowerupManager powerupManager;
  late HUD hud;
  
  int score = 0;
  int lives = 3;
  int level = 1;
  bool isPaused = false;
  bool gameOver = false;
  double gameOverTimer = 0;
  bool gameStarted = false;
  static const double autoRestartDelay = 3.0; // Auto-restart after 3 seconds

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    
    // Initialize audio system
    await AudioManager.initialize();
    
    // Add background
    add(ParallaxBackground());
    
    // Initialize managers
    levelManager = LevelManager(this);
    collisionManager = CollisionManager(this);
    powerupManager = PowerupManager(this);
    
    // Add player
    player = Player(position: Vector2(size.x / 2, size.y * 0.8));
    add(player);
    
    // Add HUD
    hud = HUD(this);
    add(hud);
    
    // Show start overlay (audio will start after user interaction)
    overlays.add('StartGame');
  }

  void startGameWithAudio() {
    if (!gameStarted) {
      gameStarted = true;
      // Start background music after user interaction
      AudioManager.playBackgroundMusic();
      // Start first level
      levelManager.startLevel(level);
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!isPaused && !gameOver) {
      collisionManager.checkCollisions();
      levelManager.update(dt);
      powerupManager.update(dt);
    } else if (gameOver) {
      // Auto-restart timer
      gameOverTimer += dt;
      if (gameOverTimer >= autoRestartDelay) {
        overlays.remove('GameOver');
        restart();
      }
    }
  }

  @override
  void onPanUpdate(DragUpdateInfo info) {
    if (!isPaused && !gameOver) {
      player.move(info.delta.global);
    }
  }

  void addScore(int points) {
    score += points;
  }

  void loseLife() {
    lives--;
    if (lives <= 0) {
      gameOver = true;
      showGameOver();
    } else {
      player.respawn();
    }
  }

  void addLife() {
    lives++;
  }

  void nextLevel() {
    level++;
    levelManager.startLevel(level);
  }

  void showGameOver() {
    overlays.add('GameOver');
  }

  void restart() {
    score = 0;
    lives = 3;
    level = 1;
    gameOver = false;
    gameOverTimer = 0;
    gameStarted = true; // Keep game started on restart
    
    // Clear all entities
    children.whereType<Enemy>().forEach((e) => e.removeFromParent());
    children.whereType<Bullet>().forEach((b) => b.removeFromParent());
    children.whereType<Powerup>().forEach((p) => p.removeFromParent());
    
    player.reset();
    powerupManager.reset();
    levelManager.startLevel(level);
    
    // Ensure music is still playing
    AudioManager.playBackgroundMusic();
  }

  @override
  void onRemove() {
    AudioManager.dispose();
    super.onRemove();
  }
}