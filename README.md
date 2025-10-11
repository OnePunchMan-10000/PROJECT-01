# ⭐ Star Defender

A space shooter game built with Flutter and Flame engine.

## 🎮 Game Features

- **Asteroid Combat**: Destroy asteroids of various sizes (small, medium, large)
- **Multiple Enemy Types**: 
  - Drone asteroids (small, fast)
  - Zigzag asteroids (medium, unpredictable movement)
  - Charger asteroids (medium, tracks player)
  - Boss asteroids (large, shoots back)
- **Power-ups**: Collect power-ups for enhanced abilities
- **Complete Audio System**: 
  - Background music
  - Laser shooting sounds
  - Three explosion types (small, medium, large)
  - Power-up collection sound
- **Enhanced Graphics**:
  - Realistic asteroid shapes with random generation
  - Rotating asteroids with craters
  - Redesigned spaceship
  - Animated star field background

## 🎯 Controls

- **Arrow Keys** or **WASD**: Move spaceship
- **Spacebar**: Shoot lasers
- **Click "START GAME"**: Begin playing with audio

## 🚀 How to Run

### Prerequisites
- Flutter SDK installed
- Chrome browser (recommended for web)

### Running the Game

```bash
# Get dependencies
flutter pub get

# Run on Chrome
flutter run -d chrome
```

## 🔊 Audio System

The game includes 6 audio files:
- `background_music.mp3` - Main game music
- `laser.mp3` - Player shooting sound
- `explosion_small.mp3` - Small asteroid destruction
- `explosion_medium.mp3` - Medium asteroid destruction
- `explosion_large.mp3` - Large asteroid destruction
- `powerup.mp3` - Power-up collection sound

**Note**: Due to browser autoplay policies, you must click "START GAME" to enable audio.

## 📁 Project Structure

```
lib/
├── main.dart                          # Entry point with start screen
├── game/
│   ├── star_defender_game.dart       # Main game logic
│   ├── components/
│   │   ├── player.dart               # Player spaceship
│   │   ├── enemy.dart                # Asteroid enemies
│   │   ├── bullet.dart               # Projectiles
│   │   ├── powerup.dart              # Power-up items
│   │   └── star_field.dart           # Background stars
│   └── managers/
│       ├── audio_manager.dart        # Audio system
│       ├── enemy_manager.dart        # Enemy spawning
│       └── powerup_manager.dart      # Power-up spawning
assets/
└── sounds/                            # Audio files
```

## 🛠️ Built With

- [Flutter](https://flutter.dev/) - UI framework
- [Flame](https://flame-engine.org/) - Game engine
- [flame_audio](https://pub.dev/packages/flame_audio) - Audio system
- [audioplayers](https://pub.dev/packages/audioplayers) - Additional audio support

## 📝 Troubleshooting

If you experience audio issues:
1. Check browser console (F12) for debug messages
2. Ensure you clicked "START GAME" button
3. Check system volume and Chrome tab is not muted
4. See `AUDIO_DEBUG_CHECKLIST.md` for detailed troubleshooting

## 📄 License

This project is open source and available for educational purposes.

## 👨‍💻 Author

Created by OnePunchMan-10000

---

**Enjoy the game! 🚀⭐**