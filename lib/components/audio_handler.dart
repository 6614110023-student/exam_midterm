import 'package:just_audio/just_audio.dart';
import 'package:rxdart/rxdart.dart';

class AudioHandler {
  // Singleton pattern to use the same player everywhere
  static final AudioHandler _instance = AudioHandler._internal();
  factory AudioHandler() => _instance;
  AudioHandler._internal();

  final AudioPlayer player = AudioPlayer();

  // Combine streams for the progress bar (current position, buffered, total duration)
  Stream<PositionData> get positionDataStream =>
      Rx.combineLatest3<Duration, Duration, Duration?, PositionData>(
          player.positionStream,
          player.bufferedPositionStream,
          player.durationStream,
          (position, bufferedPosition, duration) => PositionData(
              position, bufferedPosition, duration ?? Duration.zero));
}

class PositionData {
  final Duration position;
  final Duration bufferedPosition;
  final Duration duration;
  PositionData(this.position, this.bufferedPosition, this.duration);
}