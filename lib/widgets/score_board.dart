import 'package:flutter/material.dart';
import '../utils/avatar_utils.dart';

class ScoreBoard extends StatelessWidget {
  final String? playerXAvatarId;
  final String? playerOAvatarId;
  final int xScore;
  final int oScore;

  const ScoreBoard({
    required this.playerXAvatarId,
    required this.playerOAvatarId,
    required this.xScore,
    required this.oScore,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.grey[850],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              buildAvatarImage(playerXAvatarId, size: 24),
              const SizedBox(width: 8),
              Text(
                "Player One: $xScore",
                style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.grey[850],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              buildAvatarImage(playerOAvatarId, size: 24),
              const SizedBox(width: 8),
              Text(
                "Player Two: $oScore",
                style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
