import 'dart:math';
import 'package:flutter/material.dart';
import 'package:pacmann/direction.dart';

class MyPlayer extends StatelessWidget {
  final Direction direction;

  const MyPlayer({super.key, required this.direction});

  double getRotationAngle() {
    switch (direction) {
      case Direction.right:
        return 0;
      case Direction.left:
        return pi;
      case Direction.up:
        return -pi / 2;
      case Direction.down:
        return pi / 2;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: getRotationAngle(),
      child: Padding(
        padding: const EdgeInsets.all(1),
        child: Image.asset('assets/images/pacman.png'),
      ),
    );
  }
}
