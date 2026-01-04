import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class SoundManager {
  static final AudioPlayer _player = AudioPlayer();

  static Future<void> playReminder() async {
    if (kIsWeb) return;
    await _player.play(
      AssetSource('sounds/reminder.wav'),
      volume: 1,
    );
  }

  static Future<void> playSuccess() async {
    if (kIsWeb) return;
    await _player.play(
      AssetSource('sounds/success.wav'),
      volume: 1,
    );
  }

  static Future<void> stop() async {
    await _player.stop();
  }
}

