import 'package:flutter/material.dart';

class BottomBar extends StatelessWidget {
  final int score;
  final bool isPlaying;
  final VoidCallback onPlayPause;

  const BottomBar({
    super.key,
    required this.score,
    required this.isPlaying,
    required this.onPlayPause,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Score: $score',
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
          ElevatedButton(
            onPressed: onPlayPause,
            child: Text(isPlaying ? 'Pause' : 'Play'),
          ),
        ],
      ),
    );
  }
}
