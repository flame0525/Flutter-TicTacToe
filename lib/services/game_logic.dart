class GameLogic {
  static List<List<int>> get winningLines => [
    [0, 1, 2], [3, 4, 5], [6, 7, 8],
    [0, 3, 6], [1, 4, 7], [2, 5, 8],
    [0, 4, 8], [2, 4, 6]
  ];

  static String? checkWinner(List<String> board) {
    for (var line in winningLines) {
      if (board[line[0]].isNotEmpty &&
          board[line[0]] == board[line[1]] &&
          board[line[0]] == board[line[2]]) {
        return board[line[0]];
      }
    }

    if (!board.contains("")) {
      return "Draw";
    }

    return null;
  }

  static bool isBoardFull(List<String> board) {
    return !board.contains("");
  }

  static bool canMakeMove(int index, List<String> board, bool gameStarted, String winner) {
    return gameStarted && board[index].isEmpty && winner.isEmpty;
  }
}
