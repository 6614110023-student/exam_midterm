import 'package:flutter/material.dart';
import '../components/blinking_button.dart';

class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  bool isPlaying = false;
  bool isMuted = false;
  double progress = 0.3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton()),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Now Playing: Song 1.mp3", style: TextStyle(fontSize: 20)),
          Slider(value: progress, onChanged: (val) => setState(() => progress = val)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BlinkingButton(child: const Icon(Icons.skip_previous), onPressed: () {}),
              BlinkingButton(
                child: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                onPressed: () => setState(() => isPlaying = !isPlaying),
              ),
              BlinkingButton(child: const Icon(Icons.skip_next), onPressed: () {}),
              BlinkingButton(
                child: Icon(isMuted ? Icons.volume_off : Icons.volume_up),
                onPressed: () => setState(() => isMuted = !isMuted),
              ),
            ],
          )
        ],
      ),
    );
  }
}