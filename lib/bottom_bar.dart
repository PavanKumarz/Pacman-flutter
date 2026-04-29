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
      height: 80,
      decoration: const BoxDecoration(
        color: Colors.black,
        border: Border(top: BorderSide(color: Colors.blueAccent, width: 2)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Text(
                'SCORE: ',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              Text(
                '$score',
                style: const TextStyle(
                  color: Colors.yellowAccent,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(blurRadius: 10, color: Colors.orange),
                  ],
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: onPlayPause,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: isPlaying ? Colors.redAccent.withOpacity(0.2) : Colors.greenAccent.withOpacity(0.2),
                border: Border.all(
                  color: isPlaying ? Colors.redAccent : Colors.greenAccent,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: isPlaying ? Colors.redAccent.withOpacity(0.3) : Colors.greenAccent.withOpacity(0.3),
                    blurRadius: 10,
                  )
                ],
              ),
              child: Text(
                isPlaying ? 'PAUSE' : 'PLAY',
                style: TextStyle(
                  color: isPlaying ? Colors.redAccent : Colors.greenAccent,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
