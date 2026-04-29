import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:pacmann/ghost.dart';
import 'package:pacmann/my_player.dart';
import 'package:pacmann/direction.dart';
import 'package:pacmann/bottom_bar.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  static const int columns = 11;
  static const int rows = 19;
  static const int totalSquares = columns * rows;

  int playerIndex = 12;
  int score = 0;

  bool isPlaying = true;
  Direction currentDirection = Direction.right;

  late Set<int> food;
  Timer? gameTimer;
  final Random random = Random();

  final Set<int> barriers = {
    0,
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    21,
    22,
    32,
    33,
    43,
    44,
    54,
    55,
    65,
    66,
    76,
    87,
    88,
    89,
    90,
    91,
    92,
    94,
    95,
    96,
    97,
    98,
    110,
    111,
    112,
    113,
    114,
    116,
    117,
    118,
    119,
    120,
    121,
    131,
    132,
    142,
    143,
    153,
    154,
    164,
    165,
    175,
    176,
    186,
    187,
    198,
    199,
    200,
    201,
    202,
    203,
    204,
    205,
    206,
    207,
    208,
    197,
    77,
    68,
    57,
    46,
    35,
    24,
    25,
    26,
    28,
    29,
    30,
    39,
    41,
    48,
    50,
    52,
    59,
    63,
    70,
    71,
    72,
    74,
    138,
    139,
    140,
    145,
    147,
    151,
    156,
    158,
    160,
    162,
    167,
    171,
    173,
    178,
    180,
    181,
    182,
    184,
    135,
    134,
    136,
  };

  List<int> ghostIndex = [60, 170];

  @override
  void initState() {
    super.initState();

    food = {};
    for (int i = 0; i < totalSquares; i++) {
      if (!barriers.contains(i) && i != playerIndex) {
        food.add(i);
      }
    }

    startGame();
  }

  void startGame() {
    gameTimer?.cancel();
    isPlaying = true;
    gameTimer = Timer.periodic(const Duration(milliseconds: 200), (_) {
      movePacman();
      moveGhosts();
      checkGameOver();
    });
  }

  void pauseGame() {
    gameTimer?.cancel();
    isPlaying = false;
  }

  void eatFood() {
    if (food.remove(playerIndex)) {
      score++;
    }
  }

  void movePacman() {
    switch (currentDirection) {
      case Direction.left:
        moveLeft();
        break;
      case Direction.right:
        moveRight();
        break;
      case Direction.up:
        moveUp();
        break;
      case Direction.down:
        moveDown();
        break;
    }
  }

  void moveGhosts() {
    for (int i = 0; i < ghostIndex.length; i++) {
      final moves = [-1, 1, -columns, columns]..shuffle();
      for (final move in moves) {
        final next = ghostIndex[i] + move;
        if (next >= 0 &&
            next < totalSquares &&
            !barriers.contains(next) &&
            !ghostIndex.contains(next)) {
          ghostIndex[i] = next;
          break;
        }
      }
    }
    setState(() {});
  }

  void checkGameOver() {
    if (ghostIndex.contains(playerIndex)) {
      pauseGame();
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => AlertDialog(
          backgroundColor: Colors.grey[900],
          shape: RoundedRectangleBorder(
            side: const BorderSide(color: Colors.redAccent, width: 2),
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Center(
            child: Text(
              'GAME OVER',
              style: TextStyle(
                color: Colors.redAccent,
                fontWeight: FontWeight.bold,
                fontSize: 28,
                letterSpacing: 3,
                shadows: [Shadow(blurRadius: 10, color: Colors.red)],
              ),
            ),
          ),
          content: Text(
            'SCORE: $score',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.yellowAccent,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  restartGame();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.cyanAccent.withOpacity(0.2),
                    border: Border.all(color: Colors.cyanAccent, width: 2),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.cyanAccent.withOpacity(0.3), blurRadius: 10),
                    ],
                  ),
                  child: const Text(
                    'RESTART',
                    style: TextStyle(
                      color: Colors.cyanAccent,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }
  }

  void restartGame() {
    setState(() {
      playerIndex = 12;
      ghostIndex = [60, 170];
      score = 0;
      currentDirection = Direction.right;

      food.clear();
      for (int i = 0; i < totalSquares; i++) {
        if (!barriers.contains(i) && i != playerIndex) {
          food.add(i);
        }
      }
    });
    startGame();
  }

  void moveRight() {
    final next = playerIndex + 1;
    if ((playerIndex + 1) % columns != 0 && !barriers.contains(next)) {
      setState(() {
        playerIndex = next;
        eatFood();
      });
    }
  }

  void moveLeft() {
    final next = playerIndex - 1;
    if (playerIndex % columns != 0 && !barriers.contains(next)) {
      setState(() {
        playerIndex = next;
        eatFood();
      });
    }
  }

  void moveUp() {
    final next = playerIndex - columns;
    if (next >= 0 && !barriers.contains(next)) {
      setState(() {
        playerIndex = next;
        eatFood();
      });
    }
  }

  void moveDown() {
    final next = playerIndex + columns;
    if (next < totalSquares && !barriers.contains(next)) {
      setState(() {
        playerIndex = next;
        eatFood();
      });
    }
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: GestureDetector(
              onHorizontalDragEnd: (d) {
                setState(() {
                  currentDirection = d.primaryVelocity! < 0
                      ? Direction.left
                      : Direction.right;
                });
              },
              onVerticalDragEnd: (d) {
                setState(() {
                  currentDirection = d.primaryVelocity! < 0
                      ? Direction.up
                      : Direction.down;
                });
              },
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: totalSquares,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                ),
                itemBuilder: (context, index) {
                  if (index == playerIndex) {
                    return MyPlayer(direction: currentDirection);
                  }

                  if (ghostIndex.contains(index)) {
                    return const Ghost();
                  }

                  if (barriers.contains(index)) {
                    return Padding(
                      padding: const EdgeInsets.all(2),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.blue[800],
                          border: Border.all(color: Colors.blueAccent.withOpacity(0.8), width: 1.5),
                          borderRadius: BorderRadius.circular(4),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blueAccent.withOpacity(0.5),
                              blurRadius: 4,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  if (food.contains(index)) {
                    return Container(
                      margin: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.yellowAccent,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.8),
                            blurRadius: 10,
                            spreadRadius: 2,
                          )
                        ],
                      ),
                    );
                  }

                  return const SizedBox();
                },
              ),
            ),
          ),

          BottomBar(
            score: score,
            isPlaying: isPlaying,
            onPlayPause: () {
              setState(() {
                isPlaying ? pauseGame() : startGame();
              });
            },
          ),
        ],
      ),
    );
  }
}
