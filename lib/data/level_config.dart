import 'constants.dart';

/// Configuration for each level
class LevelConfig {
  final int level;
  final int enemyCount;
  final double spawnRate;
  final Map<EnemyType, double> enemyWeights;
  final bool hasBoss;
  
  LevelConfig({
    required this.level,
    required this.enemyCount,
    required this.spawnRate,
    required this.enemyWeights,
    required this.hasBoss,
  });
  
  /// Generate level configuration based on level number
  factory LevelConfig.forLevel(int level) {
    final isBossLevel = level % GameConstants.bossLevel == 0;
    final difficulty = 1.0 + (level - 1) * 0.1;
    
    // Adjust enemy weights based on level
    Map<EnemyType, double> weights = {
      EnemyType.drone: 0.5,
      EnemyType.zigzag: 0.3,
      EnemyType.charger: 0.2,
    };
    
    if (level >= 3) {
      weights = {
        EnemyType.drone: 0.4,
        EnemyType.zigzag: 0.35,
        EnemyType.charger: 0.25,
      };
    }
    
    if (level >= 5) {
      weights = {
        EnemyType.drone: 0.3,
        EnemyType.zigzag: 0.4,
        EnemyType.charger: 0.3,
      };
    }
    
    return LevelConfig(
      level: level,
      enemyCount: GameConstants.enemiesPerLevel + (level - 1) * 5,
      spawnRate: (2.0 / difficulty).clamp(0.5, 2.0),
      enemyWeights: weights,
      hasBoss: isBossLevel,
    );
  }
}