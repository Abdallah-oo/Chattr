import 'package:just_audio/just_audio.dart';

class AudioPlayerManager {
  AudioPlayerManager._();
  static final AudioPlayerManager instance = AudioPlayerManager._();

  AudioPlayer? _currentPlayer;
  String? _currentMessageId;

  // to play new stop last
  Future<void> play({required String messageId, required AudioPlayer player}) async {
    if (_currentPlayer != null && _currentPlayer != player) {
      await _currentPlayer!.pause();
    }

    _currentPlayer = player;
    _currentMessageId = messageId;
    await player.play();
  }

  void unregister(String messageId) {
    if (_currentMessageId == messageId) {
      _currentPlayer = null;
      _currentMessageId = null;
    }
  }
}
