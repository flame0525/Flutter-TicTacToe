import 'package:flutter/material.dart';
import '../utils/avatar_utils.dart';

class StatusDisplay extends StatelessWidget {
  final bool gameStarted;
  final String winner;
  final bool xTurn;
  final String? playerXAvatarId;
  final String? playerOAvatarId;

  const StatusDisplay({
    required this.gameStarted,
    required this.winner,
    required this.xTurn,
    required this.playerXAvatarId,
    required this.playerOAvatarId,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (gameStarted && winner.isEmpty) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Player ",
            style: TextStyle(color: Colors.white, fontSize: 32),
          ),
          buildAvatarImage(
            xTurn ? playerXAvatarId : playerOAvatarId,
            size: 34,
          ),
          const Text(
            "'s Turn",
            style: TextStyle(color: Colors.white, fontSize: 32),
          ),
        ],
      );
    } else if (gameStarted && winner == "Draw") {
      return const Text(
        "It's a Draw!",
        style: TextStyle(color: Colors.white, fontSize: 32),
      );
    } else if (gameStarted && winner == "Time's Run Out!") {
      return const Text(
        "Time's Run Out!",
        style: TextStyle(color: Colors.white, fontSize: 32),
      );
    } else if (gameStarted && (winner == "X" || winner == "O")) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          buildAvatarImage(
            winner == "X" ? playerXAvatarId : playerOAvatarId,
            size: 34,
          ),
          const SizedBox(width: 8),
          const Text(
            "has won!",
            style: TextStyle(color: Colors.white, fontSize: 32),
          ),
        ],
      );
    } else {
      return const Text(
        "Press Start to Begin",
        style: TextStyle(color: Colors.white, fontSize: 32),
      );
    }
  }
}
