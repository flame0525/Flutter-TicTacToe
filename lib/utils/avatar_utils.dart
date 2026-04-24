import 'package:flutter/material.dart';
import '../constants/avatars.dart';

Map<String, String> getAvatarById(String? id) {
  return avatarOptions.firstWhere(
    (avatar) => avatar['id'] == id,
    orElse: () => avatarOptions.first,
  );
}

Widget buildAvatarImage(String? avatarId, {double size = 32}) {
  if (avatarId == null) {
    return Icon(Icons.image_outlined, size: size, color: Colors.white70);
  }

  final avatar = getAvatarById(avatarId);
  return ClipRRect(
    borderRadius: BorderRadius.circular(size / 2),
    child: Image.network(
      avatar['url']!,
      width: size,
      height: size,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Icon(
        Icons.pets,
        size: size,
        color: Colors.white70,
      ),
    ),
  );
}

Widget buildBoardMarker(String player, String? playerXAvatarId, String? playerOAvatarId, {double size = 52}) {
  final avatarId = player == "X" ? playerXAvatarId : playerOAvatarId;
  if (avatarId == null) {
    return Text(
      player,
      style: TextStyle(
        color: player == "X" ? Colors.blue : Colors.red,
        fontSize: size,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  return buildAvatarImage(avatarId, size: size);
}
