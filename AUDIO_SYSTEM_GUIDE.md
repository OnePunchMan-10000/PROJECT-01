# Star Defender - Audio System Guide

## 🎵 Quick Reference

### **Audio Files Location**
```
assets/sounds/
├── edm-gaming-music-335408.mp3      (Background Music)
├── laser-312360.mp3                  (Player Shooting)
├── explosion-42132.mp3               (Small Explosion)
├── medium-explosion-40472.mp3        (Medium Explosion)
├── explosion-fx-343683.mp3           (Large Explosion)
└── powerup-41954.mp3                 (Power-up Collection)
```

---

## 🎮 Sound Triggers

| Event | Sound | Code Location |
|-------|-------|---------------|
| Game Start | Background Music | `star_defender_game.dart` → `onLoad()` |
| Player Shoots | Laser | `player.dart` → `shoot()` |
| Small Asteroid Destroyed | Small Explosion | `enemy.dart` → `destroy()` |
| Medium Asteroid Destroyed | Medium Explosion | `enemy.dart` → `destroy()` |
| Large Asteroid Destroyed | Large Explosion | `enemy.dart` → `destroy()` |
| Power-up Collected | Power-up Sound | `powerup.dart` → `collect()` |

---

## 🔊 Volume Levels

```dart
Background Music:  30% (0.3) - Ambient, non-intrusive
Laser Sound:       20% (0.2) - Frequent, subtle
Small Explosion:   40% (0.4) - Noticeable
Medium Explosion:  50% (0.5) - More impactful
Large Explosion:   60% (0.6) - Most dramatic
Power-up Sound:    50% (0.5) - Rewarding
```

---

## 🛠️ AudioManager API

### **Initialization**
```dart
await AudioManager.initialize();
```

### **Background Music**
```dart
AudioManager.playBackgroundMusic();  // Start music
AudioManager.stopBackgroundMusic();  // Stop music
AudioManager.pauseBackgroundMusic(); // Pause music
AudioManager.resumeBackgroundMusic(); // Resume music
```

### **Sound Effects**
```dart
AudioManager.playLaserSound();       // Player shoots
AudioManager.playSmallExplosion();   // Small asteroid
AudioManager.playMediumExplosion();  // Medium asteroid
AudioManager.playLargeExplosion();   // Large asteroid
AudioManager.playPowerupSound();     // Power-up collected
```

### **Settings**
```dart
AudioManager.toggleMusic();  // Enable/disable music
AudioManager.toggleSfx();    // Enable/disable sound effects
AudioManager.musicEnabled;   // Check music status
AudioManager.sfxEnabled;     // Check SFX status
```

### **Cleanup**
```dart
AudioManager.dispose();  // Clean up resources
```

---

## 📝 Usage Examples

### **Example 1: Play Sound on Event**
```dart
void destroyEnemy() {
  if (asteroidSize == AsteroidSize.large) {
    AudioManager.playLargeExplosion();
  }
  // ... rest of destroy logic
}
```

### **Example 2: Toggle Music**
```dart
void onMusicButtonPressed() {
  AudioManager.toggleMusic();
  // Music will pause if playing, resume if paused
}
```

### **Example 3: Check Audio Status**
```dart
if (AudioManager.musicEnabled) {
  showMusicIcon();
} else {
  showMutedIcon();
}
```

---

## 🔧 Troubleshooting

### **No Sound Playing?**
1. Check browser allows audio (Chrome may block autoplay)
2. Verify files exist in `assets/sounds/`
3. Check `pubspec.yaml` includes audio files
4. Run `flutter pub get` after adding files
5. Check console for error messages

### **Audio Lag?**
- All sounds are preloaded at startup
- If lag persists, check file sizes
- Consider compressing audio files

### **Background Music Not Looping?**
- FlameAudio.bgm.play() automatically loops
- Check if music was stopped manually
- Verify file isn't corrupted

---

## 🎯 Best Practices

1. **Always preload sounds** before playing
2. **Balance volumes** to avoid overwhelming players
3. **Use appropriate sounds** for each event size
4. **Handle errors gracefully** with try-catch
5. **Dispose audio** when game closes
6. **Test on multiple devices** for compatibility

---

## 📊 Performance Impact

- **Memory**: ~5-10 MB for all audio files
- **CPU**: Minimal (handled by browser)
- **Startup Time**: +0.5-1 second for preloading
- **Runtime**: No noticeable impact

---

## 🎨 Audio Design Philosophy

### **Background Music**
- Low volume (30%) to not distract
- Energetic EDM for action feel
- Loops seamlessly

### **Laser Sound**
- Very low volume (20%) as it plays frequently
- Quick, sharp sound
- Satisfying feedback

### **Explosions**
- Volume increases with asteroid size
- Creates sense of impact
- Rewarding destruction feedback

### **Power-ups**
- Medium volume (50%)
- Positive, uplifting sound
- Encourages collection

---

## 🔮 Future Audio Features

- [ ] Multiple music tracks
- [ ] Music track selection
- [ ] Volume sliders (0-100%)
- [ ] Sound effect variations
- [ ] Ambient space sounds
- [ ] Voice announcements
- [ ] Achievement sounds
- [ ] Menu navigation sounds

---

**Audio System Ready! 🎵🚀**