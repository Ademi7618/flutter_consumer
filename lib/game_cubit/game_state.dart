

import 'package:flutter_consumer/sign.dart';

class GameState {
  final int userScore;
  final int botScore;
  final Sign? userSign;
  final Sign? botSign;
  final String result;

  const GameState({
    this.userScore = 0,
    this.botScore = 0,
    this.userSign,
    this.botSign,
    this.result = '',
  });

  GameState copyWith({
    int? userScore,
    int? botScore,
    Sign? userSign,
    Sign? botSign,
    String? result,
  }) {
    return GameState(
      userScore: userScore ?? this.userScore,
      botScore: botScore ?? this.botScore,
      userSign: userSign ?? this.userSign,
      botSign: botSign ?? this.botSign,
      result: result ?? this.result,
    );
  }
}