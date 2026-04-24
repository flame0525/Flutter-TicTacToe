import 'package:flutter/material.dart';
import '../utils/avatar_utils.dart';

class GameBoard extends StatelessWidget {
  final List<String> board;
  final String? playerXAvatarId;
  final String? playerOAvatarId;
  final Function(int) onTap;

  const GameBoard({
    required this.board,
    required this.playerXAvatarId,
    required this.playerOAvatarId,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 3,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400, maxHeight: 400),
          child: GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: 9,
            itemBuilder: (context, i) => GestureDetector(
              onTap: () => onTap(i),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: board[i].isEmpty
                      ? const SizedBox.shrink()
                      : buildBoardMarker(
                          board[i],
                          playerXAvatarId,
                          playerOAvatarId,
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
