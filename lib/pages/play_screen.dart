import 'package:flutter/material.dart';
import 'package:x_o_game/core/theme/styles.dart';
import 'package:x_o_game/core/widgets/on_play_clicked.dart';

import '../core/theme/app_colors.dart';
import '../core/widgets/play_sceen_args.dart';

class PlayScreen extends StatefulWidget {
  static const routeName = "/play";

  const PlayScreen({super.key});

  @override
  State<PlayScreen> createState() => _PlayScreenState();
}

class _PlayScreenState extends State<PlayScreen> {
  List<String> fields = ["", "", "", "", "", "", "", "", ""];

  late PlayScreenArgs args;

  @override
  Widget build(BuildContext context) {
    args = ModalRoute.of(context)?.settings.arguments as PlayScreenArgs;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.lightBlue, AppColors.darkBlue],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,

          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 25),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  height: 76,
                  padding: EdgeInsets.all(16),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(44),
                    color: Colors.white,
                  ),
                  child: Text(
                    " ${args.firstPlayer}: $firstPlayerScore vs  ${args.secondPlayer}: $secondPlayerScore",
                    style: AppStyles.w600black32,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(top: 32.0, bottom: 24),
                  child: WhoTurn(turn: getTurn()),
                ),

                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(44),
                    ),
                    child: Column(
                      children: [
                        // fields[0].isNotEmpty? Image.asset("assets/images/${fields[0]}.png") : SizedBox(height: double.infinity,)
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(
                                child: SizedBox(
                                  child: OnPlayClicked(
                                    symbolText: fields[0],
                                    index: 0,
                                    onClick: onPlay,
                                  ),
                                ),
                              ),
                              Container(
                                width: 1,
                                height: double.infinity,
                                color: AppColors.black,
                                margin: EdgeInsets.symmetric(horizontal: 6),
                              ),
                              Expanded(
                                child: SizedBox(
                                  child: OnPlayClicked(
                                    symbolText: fields[1],
                                    index: 1,
                                    onClick: onPlay,
                                  ),
                                ),
                              ),
                              Container(
                                width: 1,
                                height: double.infinity,
                                color: AppColors.black,
                                margin: EdgeInsets.symmetric(horizontal: 6),
                              ),
                              Expanded(
                                child: SizedBox(
                                  child: OnPlayClicked(
                                    symbolText: fields[2],
                                    index: 2,
                                    onClick: onPlay,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          height: 1,
                          width: double.infinity,
                          color: AppColors.black,
                        ),

                        Expanded(
                          child: Row(
                            children: [
                              Expanded(
                                child: SizedBox(
                                  child: OnPlayClicked(
                                    symbolText: fields[3],
                                    index: 3,
                                    onClick: onPlay,
                                  ),
                                ),
                              ),
                              Container(
                                width: 1,
                                height: double.infinity,
                                color: AppColors.black,
                                margin: EdgeInsets.symmetric(horizontal: 6),
                              ),
                              Expanded(
                                child: SizedBox(
                                  child: OnPlayClicked(
                                    symbolText: fields[4],
                                    index: 4,
                                    onClick: onPlay,
                                  ),
                                ),
                              ),
                              Container(
                                width: 1,
                                height: double.infinity,
                                color: AppColors.black,
                                margin: EdgeInsets.symmetric(horizontal: 6),
                              ),
                              Expanded(
                                child: SizedBox(
                                  child: OnPlayClicked(
                                    symbolText: fields[5],
                                    index: 5,
                                    onClick: onPlay,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          height: 1,
                          width: double.infinity,
                          color: AppColors.black,
                        ),

                        Expanded(
                          child: Row(
                            children: [
                              Expanded(
                                child: SizedBox(
                                  child: OnPlayClicked(
                                    symbolText: fields[6],
                                    index: 6,
                                    onClick: onPlay,
                                  ),
                                ),
                              ),
                              Container(
                                width: 1,
                                height: double.infinity,
                                color: AppColors.black,
                                margin: EdgeInsets.symmetric(horizontal: 6),
                              ),
                              Expanded(
                                child: SizedBox(
                                  child: OnPlayClicked(
                                    symbolText: fields[7],
                                    index: 7,
                                    onClick: onPlay,
                                  ),
                                ),
                              ),
                              Container(
                                width: 1,
                                height: double.infinity,
                                color: AppColors.black,
                                margin: EdgeInsets.symmetric(horizontal: 6),
                              ),
                              Expanded(
                                child: SizedBox(
                                  child: OnPlayClicked(
                                    symbolText: fields[8],
                                    index: 8,
                                    onClick: onPlay,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  int counter = 0;
  int firstPlayerScore = 0;
  int secondPlayerScore = 0;

  void onPlay(int index) {
    if (fields[index].isEmpty) {
      if (counter % 2 == 0) {
        fields[index] = args.firstPlayer;
      } else {
        fields[index] = args.secondPlayer;
      }
      setState(() {});
      counter++;

      if (checkWinner(args.firstPlayer)) {
        firstPlayerScore++;
        resetScreen();
      } else if (checkWinner(args.secondPlayer)) {
        secondPlayerScore++;
        resetScreen();
      } else if (counter == 9) {
        resetScreen();
      }
    }
  }

  bool checkWinner(String symbol) {
    for (int i = 0; i < 9; i += 3) {
      if (fields[i] == symbol &&
          fields[i + 1] == symbol &&
          fields[i + 2] == symbol) {
        return true;
      }
    }
    for (int i = 0; i < 3; i++) {
      if (fields[i] == symbol &&
          fields[i + 3] == symbol &&
          fields[i + 6] == symbol) {
        return true;
      }
    }

    if (fields[0] == symbol && fields[4] == symbol && fields[8] == symbol) {
      return true;
    }

    if (fields[2] == symbol && fields[4] == symbol && fields[6] == symbol) {
      return true;
    }

    return false;
  }

  void resetScreen() {
    if (checkWinner(args.firstPlayer) ||
        checkWinner(args.secondPlayer) ||
        counter == 9) {
      fields = ["", "", "", "", "", "", "", "", ""];

      counter = 0;

      setState(() {});
    }
  }

  String getTurn() {
    return counter % 2 == 0 ? args.firstPlayer : args.secondPlayer;
  }
}

class WhoTurn extends StatelessWidget {
  String turn;

  WhoTurn({super.key, required this.turn});

  @override
  Widget build(BuildContext context) {
    return Text("Player $turn’s Turn", style: AppStyles.w700white36);
  }
}
