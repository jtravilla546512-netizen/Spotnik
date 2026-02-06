import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import '../models/data_models.dart';

final audioPlayerProvider = Provider<AudioPlayer>((ref) {
  final player = AudioPlayer();
  
  // Listen to playback state to update the provider
  player.playerStateStream.listen((state) {
    ref.read(isPlayingProvider.notifier).state = state.playing;
  });

  ref.onDispose(() {
    player.dispose();
  });
  return player;
});

final currentSongProvider = StateProvider<Song?>((ref) => null);
final isPlayingProvider = StateProvider<bool>((ref) => false);

// Correct implementation
final audioControllerProvider = Provider<AudioController>((ref) => AudioController(ref));

class AudioController {
  final Ref _ref;
  AudioPlayer get _player => _ref.read(audioPlayerProvider);

  AudioController(this._ref);

  Future<void> play(Song song) async {
    _ref.read(currentSongProvider.notifier).state = song;
    print('Attempting to play: ${song.title} from ${song.audioUrl}');
    
    try {
      if (_player.playing) await _player.stop();
      
      // Attempt to load the URL
      final duration = await _player.setUrl(song.audioUrl);
      print('Audio loaded. Duration: $duration');
      
      _player.play();
      print('Playback started');
    } catch (e) {
      if (e.toString().contains('AbortError') || e.toString().contains('interrupted')) {
        print('Playback interrupted by new request');
        return;
      }
      print("Error loading audio: $e");
       // On web, this often happens due to CORS or format. 
       // Try to load a known working fallback if it's a mock song.
       if (song.id.startsWith('mock_')) {
          print("Mock audio failed. Trying fallback URL.");
          try {
             await _player.setUrl('https://codeskulptor-demos.commondatastorage.googleapis.com/GalaxyInvaders/theme_01.mp3');
             _player.play();
          } catch (e2) {
             print("Fallback failed too: $e2");
          }
       }
    }
  }

  void pause() => _player.pause();
  void resume() => _player.play();
  
  void toggle() {
    if (_player.playing) {
      _player.pause();
    } else {
      _player.play();
    }
  }
}
