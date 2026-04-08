import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:math';

import 'package:flutter_consumer/game_cubit/game_state.dart';
import 'package:flutter_consumer/game_logic.dart';
import 'package:flutter_consumer/sign.dart';

class GameCubit extends Cubit<GameState> {
  GameCubit() : super(const GameState());

  void play(Sign userSign) {
    final botSign = Sign.values[Random().nextInt(Sign.values.length)];
    final result = getWinner(userSign, botSign);

    int userScore = state.userScore;
    int botScore = state.botScore;

    if (result == 'You Win!') userScore++;
    if (result == 'Bot Wins!') botScore++;

    emit(state.copyWith(
      userSign: userSign,
      botSign: botSign,
      result: result,
      userScore: userScore,
      botScore: botScore,
    ));
  }

  void reset() {
    emit(const GameState());
  }
}