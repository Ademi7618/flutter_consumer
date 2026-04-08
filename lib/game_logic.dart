import 'package:flutter_consumer/sign.dart';

String getWinner(Sign user, Sign bot) {
  if (user == bot) return 'Draw!';
  if ((user == Sign.rock && bot == Sign.scissors) ||
      (user == Sign.paper && bot == Sign.rock) ||
      (user == Sign.scissors && bot == Sign.paper)) {
    return 'You Win!';
  } else {
    return 'Bot Wins!';
  }
}