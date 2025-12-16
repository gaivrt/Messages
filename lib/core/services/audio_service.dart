import 'package:audioplayers/audioplayers.dart';

class AudioService {
  final AudioPlayer _sfxPlayer = AudioPlayer();
  final AudioPlayer _bgmPlayer = AudioPlayer();

  AudioService() {
    // Basic setup if needed
    _bgmPlayer.setReleaseMode(ReleaseMode.loop); // BGM should loop
  }

  /// Play a sound effect (fire and forget)
  Future<void> playSfx(String assetPath) async {
    print("DEBUG: AudioService.playSfx('$assetPath') called");
    try {
      // For SFX, we might want to create a new player instance per sound
      // to allow overlapping, or use a pool. For now, simple single player.
      // Actually, creating a new player for each SFX is safer for overlap.
      final player = AudioPlayer();
      await player.setSource(AssetSource(assetPath));
      await player.resume();
      // Dispose after finish? AudioPlayer has 'onPlayerComplete'
      player.onPlayerComplete.listen((event) {
        player.dispose();
      });
    } catch (e) {
      print("Warning: Failed to play SFX '$assetPath': $e");
    }
  }

  /// Play background music (loops)
  Future<void> playBgm(String assetPath) async {
    try {
      await _bgmPlayer.stop(); // Stop current
      await _bgmPlayer.setSource(AssetSource(assetPath));
      await _bgmPlayer.setVolume(0.5); // Default BGM lower
      await _bgmPlayer.resume();
    } catch (e) {
      print("Warning: Failed to play BGM '$assetPath': $e");
    }
  }

  Future<void> stopBgm() async {
    await _bgmPlayer.stop();
  }

  Future<void> setBgmVolume(double volume) async {
    await _bgmPlayer.setVolume(volume);
  }
}
