import 'dart:io';
import 'dart:math';

class TicTacToe {
  late List<List<String>> board;
  late int size;
  late String currentPlayer;
  late bool vsBot;

  TicTacToe() {
    initializeGame();
  }

  void initializeGame() {
    while (true) {
      try {
        print('Введите размер игрового поля (например, 3 для 3x3):');
        size = int.parse(stdin.readLineSync()!);
        if (size < 3) {
          print('Размер поля должен быть не менее 3!');
          continue;
        }
        break;
      } catch (e) {
        print('Ошибка: введите целое число!');
      }
    }
    board = List.generate(size, (_) => List.filled(size, ' '));
    vsBot = chooseGameMode();
    currentPlayer = Random().nextBool() ? 'X' : 'O';
  }

  bool chooseGameMode() {
    print(
      'Выберите режим игры: 1 - игрок против игрока, 2 - игрок против робота',
    );
    String? choice = stdin.readLineSync();
    return choice == '2';
  }

  void printBoard() {
    for (int i = 0; i < size; i++) {
      print('|' + board[i].map((cell) => ' $cell ').join('|') + '|');
      print('-' * (size * 4 + 1));
    }
  }

  bool isValidMove(int row, int col) {
    return row >= 0 &&
        row < size &&
        col >= 0 &&
        col < size &&
        board[row][col] == ' ';
  }

  void playerMove() {
    while (true) {
      try {
        print(
          'Ход игрока $currentPlayer (введите строку и столбец, например "1 2"):',
        );
        var input = stdin.readLineSync()!.split(' ');
        if (input.length != 2) {
          print('Ошибка: введите два числа, разделенных пробелом!');
          continue;
        }
        int row = int.parse(input[0]) - 1;
        int col = int.parse(input[1]) - 1;
        if (isValidMove(row, col)) {
          board[row][col] = currentPlayer;
          break;
        } else {
          print('Недопустимый ход! Попробуйте снова.');
        }
      } catch (e) {
        print('Ошибка: введите корректные числа!');
      }
    }
  }

  void botMove() {
    print('Ход робота ($currentPlayer)...');
    var emptyCells = <List<int>>[];
    for (int i = 0; i < size; i++) {
      for (int j = 0; j < size; j++) {
        if (board[i][j] == ' ') {
          emptyCells.add([i, j]);
        }
      }
    }
    if (emptyCells.isNotEmpty) {
      var move = emptyCells[Random().nextInt(emptyCells.length)];
      board[move[0]][move[1]] = currentPlayer;
    }
  }

  bool checkWin() {
    for (int i = 0; i < size; i++) {
      if (board[i].every((cell) => cell == currentPlayer)) return true;
    }
    for (int j = 0; j < size; j++) {
      bool win = true;
      for (int i = 0; i < size; i++) {
        if (board[i][j] != currentPlayer) {
          win = false;
          break;
        }
      }
      if (win) return true;
    }
    bool diagWin = true;
    for (int i = 0; i < size; i++) {
      if (board[i][i] != currentPlayer) {
        diagWin = false;
        break;
      }
    }
    if (diagWin) return true;
    diagWin = true;
    for (int i = 0; i < size; i++) {
      if (board[i][size - 1 - i] != currentPlayer) {
        diagWin = false;
        break;
      }
    }
    return diagWin;
  }

  bool isBoardFull() {
    return board.every((row) => row.every((cell) => cell != ' '));
  }

  void switchPlayer() {
    currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
  }

  void play() {
    while (true) {
      printBoard();
      if (vsBot && currentPlayer == 'O') {
        botMove();
      } else {
        playerMove();
      }
      if (checkWin()) {
        printBoard();
        print('Игрок $currentPlayer победил!');
        break;
      }
      if (isBoardFull()) {
        printBoard();
        print('Ничья!');
        break;
      }
      switchPlayer();
    }
    playAgain();
  }

  void playAgain() {
    print('Хотите сыграть еще раз? (y/n)');
    if (stdin.readLineSync()?.toLowerCase() == 'y') {
      initializeGame();
      play();
    }
  }
}

void main() {
  print('Добро пожаловать в игру Крестики-нолики!');
  TicTacToe game = TicTacToe();
  game.play();
}
