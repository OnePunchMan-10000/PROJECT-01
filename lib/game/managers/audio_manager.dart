import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/foundation.dart';

class AudioManager {
  static bool _initialized = false;
  static bool musicEnabled = true;
  static bool sfxEnabled = true;

  // Initialize audio system
  static Future<void> initialize() async {
    if (_initialized) return;
    
    try {
      if (kDebugMode) {
        print('🔊 Initializing AudioManager...');
      }
      
      // Preload all sound effects for instant playback
      await FlameAudio.audioCache.loadAll([
        'sounds/laser-312360.mp3',
        'sounds/explosion-42132.mp3',
        'sounds/explosion-fx-343683.mp3',
        'sounds/medium-explosion-40472.mp3',
        'sounds/powerup-41954.mp3',
      ]);
      
      _initialized = true;
      if (kDebugMode) {
        print('✅ AudioManager initialized successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error initializing AudioManager: $e');
      }
    }
  }

  // Background music
  static Future<void> playBackgroundMusic() async {
    if (!musicEnabled) {
      if (kDebugMode) {
        print('🔇 Music is disabled');
      }
      return;
    }
    try {
      if (kDebugMode) {
        print('🎵 Starting background music...');
      }
      await FlameAudio.bgm.play('sounds/edm-gaming-music-335408.mp3', volume: 0.5);
      if (kDebugMode) {
        print('✅ Background music playing');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error playing background music: $e');
      }
    }
  }

  static void stopBackgroundMusic() {
    FlameAudio.bgm.stop();
  }

  static void pauseBackgroundMusic() {
    FlameAudio.bgm.pause();
  }

  static void resumeBackgroundMusic() {
    if (musicEnabled) {
      FlameAudio.bgm.resume();
    }
  }

  // Sound effects
  static Future<void> playLaserSound() async {
    if (!sfxEnabled) return;
    try {
      if (kDebugMode) {
        print('🔫 Playing laser sound');
      }
      await FlameAudio.play('sounds/laser-312360.mp3', volume: 0.4);
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error playing laser sound: $e');
      }
    }
  }

  static Future<void> playSmallExplosion() async {
    if (!sfxEnabled) return;
    try {
      await FlameAudio.play('sounds/explosion-42132.mp3', volume: 0.4);
    } catch (e) {
      print('Error playing small explosion: $e');
    }
  }

  static Future<void> playMediumExplosion() async {
    if (!sfxEnabled) return;
    try {
      await FlameAudio.play('sounds/medium-explosion-40472.mp3', volume: 0.5);
    } catch (e) {
      print('Error playing medium explosion: $e');
    }
  }

  static Future<void> playLargeExplosion() async {
    if (!sfxEnabled) return;
    try {
      await FlameAudio.play('sounds/explosion-fx-343683.mp3', volume: 0.6);
    } catch (e) {
      print('Error playing large explosion: $e');
    }
  }

  static Future<void> playPowerupSound() async {
    if (!sfxEnabled) return;
    try {
      await FlameAudio.play('sounds/powerup-41954.mp3', volume: 0.5);
    } catch (e) {
      print('Error playing powerup sound: $e');
    }
  }

  // Settings
  static void toggleMusic() {
    musicEnabled = !musicEnabled;
    if (musicEnabled) {
      resumeBackgroundMusic();
    } else {
      pauseBackgroundMusic();
    }
  }

  static void toggleSfx() {
    sfxEnabled = !sfxEnabled;
  }

  // Cleanup
  static void dispose() {
    stopBackgroundMusic();
    FlameAudio.audioCache.clearAll();
  }
}