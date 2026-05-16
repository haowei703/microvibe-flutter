import 'dart:async';
import 'package:injectable/injectable.dart';
import 'video_action_signals.dart';

export 'video_action_signals.dart';

@lazySingleton
class VideoActionBus {
  final _controller = StreamController<VideoActionSignal>.broadcast();

  Stream<VideoActionSignal> get signals => _controller.stream;

  void fire(VideoActionSignal signal) {
    _controller.add(signal);
  }

  void dispose() {
    _controller.close();
  }
}
