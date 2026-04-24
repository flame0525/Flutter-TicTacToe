import 'package:flutter/material.dart';
import '../constants/avatars.dart';
import '../utils/avatar_utils.dart';

class AvatarSelector extends StatelessWidget {
  final String? playerXAvatarId;
  final String? playerOAvatarId;
  final bool canStartGame;
  final Function(String?) onPlayerXSelected;
  final Function(String?) onPlayerOSelected;

  const AvatarSelector({
    required this.playerXAvatarId,
    required this.playerOAvatarId,
    required this.canStartGame,
    required this.onPlayerXSelected,
    required this.onPlayerOSelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Choose Player Icons",
            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text(
                "Player X",
                style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
              ),
              DropdownButton<String>(
                value: playerXAvatarId,
                dropdownColor: Colors.grey[800],
                hint: const Text("Pick icon", style: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
                items: avatarOptions.map((avatar) {
                  final id = avatar['id']!;
                  return DropdownMenuItem<String>(
                    value: id,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        buildAvatarImage(id, size: 24),
                        const SizedBox(width: 8),
                        Text(avatar['name']!),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: onPlayerXSelected,
              ),
              const Text(
                "Player O",
                style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
              ),
              DropdownButton<String>(
                value: playerOAvatarId,
                dropdownColor: Colors.grey[800],
                hint: const Text("Pick icon", style: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
                items: avatarOptions
                    .where((avatar) =>
                        avatar['id'] == playerOAvatarId ||
                        avatar['id'] != playerXAvatarId)
                    .map((avatar) {
                  final id = avatar['id']!;
                  return DropdownMenuItem<String>(
                    value: id,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        buildAvatarImage(id, size: 24),
                        const SizedBox(width: 8),
                        Text(avatar['name']!),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: onPlayerOSelected,
              ),
            ],
          ),
          if (!canStartGame)
            const Padding(
              padding: EdgeInsets.only(top: 6),
              child: Text(
                "Choose different icons for both players.",
                style: TextStyle(color: Colors.orangeAccent, fontSize: 13),
              ),
            ),
        ],
      ),
    );
  }
}
