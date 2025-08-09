import 'package:flutter/material.dart';
import 'package:x_o_game/core/theme/app_colors.dart';
import 'package:x_o_game/pages/play_screen.dart';
import '../core/theme/styles.dart';
import '../core/widgets/f_screen_container.dart';
import '../core/widgets/play_sceen_args.dart';

class FirstScreen extends StatelessWidget {
  static const routeName = "/first";

  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.lightBlue, AppColors.darkBlue],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,

        body: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset("assets/images/x_o.png", fit: BoxFit.cover),
                Text("Tic-Tac-Toe", style: AppStyles.w900white40),
              ],
            ),

            Text("Pick who goes first?", style: AppStyles.w500white24),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.of(context).pushNamed(
                      PlayScreen.routeName,
                      arguments: PlayScreenArgs(
                        firstPlayer: "x",
                        secondPlayer: "o",
                      ),
                    );
                  },
                  child: FScreenContainer(imagePath: "assets/images/x.png"),
                ),

                InkWell(
                  onTap: () {
                    Navigator.of(context).pushNamed(
                      PlayScreen.routeName,
                      arguments: PlayScreenArgs(
                        firstPlayer: "o",
                        secondPlayer: "x",
                      ),
                    );
                  },
                  child: FScreenContainer(imagePath: "assets/images/o.png"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
