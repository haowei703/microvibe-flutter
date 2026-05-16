import 'package:injectable/injectable.dart';
import 'package:media_kit/media_kit.dart';

@lazySingleton
class VideoPlaybackManager {
  Player? _activePlayer;

  /// 请求播放指定的播放器，并暂停当前正在播放的播放器
  void requestPlay(Player player) {
    try {
      if (_activePlayer != null && _activePlayer != player) {
        _activePlayer!.pause();
      }
    } catch (_) {
      // 忽略已销毁播放器的报错
    }

    _activePlayer = player;
    try {
      _activePlayer!.play();
    } catch (_) {
      _activePlayer = null;
    }
  }

  /// 暂停指定的播放器
  void pause(Player player) {
    if (_activePlayer == player) {
      try {
        player.pause();
      } catch (_) {
        _activePlayer = null;
      }
    }
  }

  /// 暂停全局正在播放的播放器
  void pauseGlobal() {
    try {
      _activePlayer?.pause();
    } catch (_) {
      _activePlayer = null;
    }
  }

  /// 当播放器被销毁时调用，防止持有僵尸引用
  void onPlayerDisposed(Player player) {
    if (_activePlayer == player) {
      _activePlayer = null;
    }
  }

  /// 清除引用并暂停
  void stopAll() {
    try {
      _activePlayer?.pause();
    } catch (_) {
      // ignore
    }
    _activePlayer = null;
  }
}
