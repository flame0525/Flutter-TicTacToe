import 'package:flutter/material.dart';
import 'dart:async';
import '../services/game_logic.dart';
import '../widgets/avatar_selector.dart';
import '../widgets/score_board.dart';
import '../widgets/status_display.dart';
import '../widgets/game_board.dart';

class TicTacToe extends StatefulWidget {
  const TicTacToe({super.key});

  @override
  State<TicTacToe> createState() => _TicTacToeState();
}

class _TicTacToeState extends State<TicTacToe> {
  List<String> board = List.filled(9, "");
  bool xTurn = true;
  String winner = "";
  int xScore = 0;
  int oScore = 0;
  String? playerXAvatarId;
  String? playerOAvatarId;
  bool gameStarted = false;
  bool hasGameBeenStarted = false;
  int timeRemaining = 20;
  Timer? timer;

  bool get _canStartGame {
    return playerXAvatarId != null &&
        playerOAvatarId != null &&
        playerXAvatarId != playerOAvatarId;
  }

  void _setPlayerXAvatar(String? selectedId) {
    setState(() {
      playerXAvatarId = selectedId;
      if (playerXAvatarId == playerOAvatarId) {
        playerOAvatarId = null;
      }
    });
  }

  void _setPlayerOAvatar(String? selectedId) {
    setState(() {
      playerOAvatarId = selectedId;
      if (playerOAvatarId == playerXAvatarId) {
        playerXAvatarId = null;
      }
    });
  }

  void _handleTap(int index) {
    if (!GameLogic.canMakeMove(index, board, gameStarted, winner)) return;

    setState(() {
      board[index] = xTurn ? "X" : "O";
      xTurn = !xTurn;
      _checkWinner();
    });
  }

  void _checkWinner() {
    final result = GameLogic.checkWinner(board);
    if (result != null) {
      setState(() {
        winner = result;
        if (winner == "X") {
          xScore++;
        } else if (winner == "O") {
          oScore++;
        }
      });
      timer?.cancel();
    }
  }

  void _reset() {
    setState(() {
      board = List.filled(9, "");
      xTurn = true;
      winner = "";
      gameStarted = true;
      timeRemaining = 20;
    });
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (_) => _updateTimer());
  }

  void _startGame() {
    if (!_canStartGame) return;

    setState(() {
      gameStarted = true;
      hasGameBeenStarted = true;
      timeRemaining = 20;
    });
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (_) => _updateTimer());
  }

  void _updateTimer() {
    setState(() {
      timeRemaining--;
      if (timeRemaining <= 0) {
        winner = "Time's Run Out!";
        timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text("Tic Tac Toe"),
        backgroundColor: const Color(0xFF0D47A1),
        actions: [
          if (gameStarted && winner == "")
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Text(
                  "Time: ${timeRemaining}s",
                  style: TextStyle(
                    color: timeRemaining <= 10 ? Colors.red : Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ScoreBoard(
                      playerXAvatarId: playerXAvatarId,
                      playerOAvatarId: playerOAvatarId,
                      xScore: xScore,
                      oScore: oScore,
                    ),
                    const SizedBox(height: 16),
                    StatusDisplay(
                      gameStarted: gameStarted,
                      winner: winner,
                      xTurn: xTurn,
                      playerXAvatarId: playerXAvatarId,
                      playerOAvatarId: playerOAvatarId,
                    ),
                  ],
                ),
              ),
            ),
          ),
          GameBoard(
            board: board,
            playerXAvatarId: playerXAvatarId,
            playerOAvatarId: playerOAvatarId,
            onTap: _handleTap,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 50),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: AvatarSelector(
                      playerXAvatarId: playerXAvatarId,
                      playerOAvatarId: playerOAvatarId,
                      canStartGame: _canStartGame,
                      onPlayerXSelected: _setPlayerXAvatar,
                      onPlayerOSelected: _setPlayerOAvatar,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                if (!hasGameBeenStarted)
                  ElevatedButton(
                    onPressed: _canStartGame ? _startGame : null,
                    child: const Text("Start Game"),
                  ),
                if (hasGameBeenStarted)
                  ElevatedButton(
                    onPressed: _reset,
                    child: const Text("Restart Game"),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
