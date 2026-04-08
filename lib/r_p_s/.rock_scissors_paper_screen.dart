import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'game_cubit.dart';
import 'game_state.dart';
import 'sign.dart';

class RockScissorsPaperScreen extends StatelessWidget {
  const RockScissorsPaperScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GameCubit(),
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<GameCubit, GameState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20),
                  Center(
                    child: Text(
                      'Bot:${state.botScore}  VS  You:${state.userScore}',
                      style:
                          TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Center(
                    child: Text(
                      state.result,
                      style: TextStyle(fontSize: 30),
                    ),
                  ),
                  SizedBox(height: 40),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (state.botSign != null)
                          Image.asset(signImages[state.botSign!]!,
                              width: 100, height: 100),
                        if (state.userSign != null)
                          Image.asset(signImages[state.userSign!]!,
                              width: 100, height: 100),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: Sign.values.map((sign) {
                          return buildButton(sign, () {
                            context.read<GameCubit>().play(sign);
                          });
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget buildButton(Sign sign, Function() onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: Colors.grey, borderRadius: BorderRadius.circular(8)),
        child: Column(
          children: [
            Image.asset(signImages[sign]!, width: 50, height: 50),
            SizedBox(height: 5),
            Text(
              sign.name,
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}

























