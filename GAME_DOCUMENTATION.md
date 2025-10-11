# Star Defender - Complete Game Documentation

## 🎮 Game Overview
Star Defender is a 2D top-down space shooter mobile game built with Flutter and Flame game engine.

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point
├── data/
│   ├── constants.dart                 # Game constants and enums
│   └── level_config.dart              # Level configuration
├── game/
│   ├── star_defender_game.dart        # Main game class
│   ├── components/
│   │   ├── background.dart            # Parallax starfield
│   │   ├── player.dart                # Player ship
│   │   ├── enemy.dart                 # Enemy ships (4 types)
│   │   ├── bullet.dart                # Projectiles
│   │   └── powerup.dart               # Power-ups (5 types)
│   ├── managers/
│   │   ├── level_manager.dart         # Level progression & enemy spawning
│   │   ├── collision_manager.dart     # Collision detection
│   │   └── powerup_manager.dart       # Power-up effects
│   └── ui/
│       └── hud.dart                   # Heads-up display
```

## 🎯 Game Features

### Player
- **Controls**: Touch/drag to move ship
- **Auto-firing**: Ship automatically shoots bullets
- **Invincibility**: 2 seconds after taking damage
- **Lives**: Starts with 3 lives

### Enemies (4 Types)
1. **Drone** (Red Square)
   - Health: 1 + (level/5)
   - Speed: 100 + (level*5)
   - Movement: Straight down
   - Score: 10 points

2. **Zigzag** (Purple Diamond)
   - Health: 2 + (level/3)
   - Speed: 120 + (level*5)
   - Movement: Zigzag pattern
   - Score: 25 points

3. **Charger** (Orange Circle)
   - Health: 3 + (level/3)
   - Speed: 150 + (level*5)
   - Movement: Charges at player
   - Score: 30 points

4. **Boss** (Large Red Square)
   - Health: 50 + (level*5)
   - Speed: 30
   - Movement: Side-to-side, shoots bullets
   - Score: 500 points
   - Appears: Every 5 levels

### Power-ups (5 Types)
1. **Shield (S)** - Blue
   - Makes player invincible for 5 seconds
   
2. **Rapid Fire (R)** - Orange
   - Doubles fire rate for 8 seconds
   
3. **Extra Life (+)** - Green
   - Adds one life
   
4. **Magnet (M)** - Yellow
   - Attracts nearby power-ups (placeholder)
   
5. **Nuke (N)** - Red
   - Destroys all enemies on screen

### Level Progression
- **Enemies per level**: 10 + (level * 5)
- **Spawn rate**: Decreases with level (min 0.5s)
- **Boss levels**: Every 5 levels (5, 10, 15, etc.)
- **Difficulty scaling**: Enemy health and speed increase with level

## 🎨 Visual Design

### Color Scheme
- **Background**: Dark blue gradient (0xFF0a0e27 → 0xFF1a1f3a)
- **Player**: Cyan triangle with orange thrust
- **Enemies**: Red, Purple, Orange based on type
- **Bullets**: Cyan (player), Red (enemy)
- **Power-ups**: Color-coded by type

### UI Elements
- **Score**: Top left
- **Lives**: Top right
- **Level**: Top center
- **Stars**: Parallax scrolling background (100 stars)

## 🎮 Game Mechanics

### Collision Detection
- Player bullets vs enemies
- Enemy bullets vs player
- Enemies vs player (collision damage)
- Power-ups vs player (collection)

### Scoring System
- Drone: 10 points
- Zigzag: 25 points
- Charger: 30 points
- Boss: 500 points

### Difficulty Scaling
- More enemies per level
- Faster spawn rates
- Increased enemy health
- Higher enemy speeds
- Boss battles every 5 levels

## 🔧 Technical Details

### Dependencies
```yaml
flame: ^1.10.0           # Game engine
flame_forge2d: ^0.16.0   # Physics (optional)
flame_audio: ^2.1.0      # Audio support
provider: ^6.1.1         # State management
```

### Key Classes

#### StarDefenderGame
- Main game loop
- Manages game state (score, lives, level)
- Handles input (pan/drag)
- Coordinates managers

#### Player
- Auto-firing system
- Movement with boundary checking
- Invincibility system
- Fire rate upgrades

#### Enemy
- Type-based behavior
- Health system
- Movement patterns
- Bullet shooting (boss)

#### LevelManager
- Enemy spawning
- Level progression
- Difficulty scaling
- Boss spawning logic

#### CollisionManager
- AABB collision detection
- Handles all collision types
- Damage application

#### PowerupManager
- Power-up spawning (15% chance)
- Effect activation
- Timer management

## 🎯 How to Play

1. **Start Game**: Launch the app
2. **Move**: Drag your finger to move the ship
3. **Shoot**: Ship auto-fires (no manual control needed)
4. **Collect Power-ups**: Touch to collect
5. **Avoid**: Enemy ships and bullets
6. **Survive**: Complete waves to advance levels
7. **Boss Fight**: Every 5 levels

## 🚀 Running the Game

### Install Dependencies
```bash
flutter pub get
```

### Run on Device
```bash
# Android
flutter run

# iOS
flutter run -d ios

# Windows
flutter run -d windows

# Web
flutter run -d chrome
```

### Build Release
```bash
# Android APK
flutter build apk --release

# iOS
flutter build ios --release

# Windows
flutter build windows --release
```

## 🐛 Known Issues & Limitations

1. **No sound effects** - Audio implementation pending
2. **No sprite assets** - Using geometric shapes
3. **No game over screen** - Overlay not implemented
4. **No pause menu** - Pause functionality exists but no UI
5. **Magnet power-up** - Not fully implemented
6. **No save system** - High scores not persisted

## 🔮 Future Enhancements

### High Priority
- [ ] Add sound effects and music
- [ ] Create sprite assets for ships
- [ ] Implement game over screen
- [ ] Add pause menu
- [ ] Save high scores locally

### Medium Priority
- [ ] Add particle effects for explosions
- [ ] Implement screen shake on hits
- [ ] Add boss health bar
- [ ] Create main menu
- [ ] Add settings screen

### Low Priority
- [ ] Multiple player ships to choose from
- [ ] Achievement system
- [ ] Leaderboards (online)
- [ ] More enemy types
- [ ] More power-ups
- [ ] Different weapon types

## 📝 Code Quality

### Current Status
- ✅ All core features implemented
- ✅ Clean architecture (components, managers, data)
- ✅ Type-safe with enums
- ⚠️ Some deprecation warnings (HasGameRef)
- ⚠️ No unit tests

### Improvements Needed
1. Replace deprecated `HasGameRef` with `HasGameReference`
2. Add unit tests for game logic
3. Add widget tests for UI
4. Implement proper error handling
5. Add documentation comments

## 🎓 Learning Resources

### Flame Engine
- [Official Docs](https://docs.flame-engine.org/)
- [Examples](https://examples.flame-engine.org/)
- [GitHub](https://github.com/flame-engine/flame)

### Flutter
- [Flutter Docs](https://flutter.dev/docs)
- [Dart Docs](https://dart.dev/guides)

## 📄 License
This is a sample game project for educational purposes.

## 👥 Credits
- Built with Flutter & Flame
- Game design: Star Defender concept
- Implementation: Complete game code

---

**Version**: 1.0.0  
**Last Updated**: 2025-01-10  
**Status**: ✅ Fully Functional