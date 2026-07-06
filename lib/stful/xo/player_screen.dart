import 'package:first_flutter_project/model/game_screen_args.dart';
import 'package:first_flutter_project/stful/xo/app_colors.dart';
import 'package:first_flutter_project/stful/xo/game_screen.dart';
import 'package:first_flutter_project/stful/xo/player_symbol.dart';
import 'package:flutter/material.dart';

class PlayerScreen extends StatelessWidget {
  static String routeName = 'player_screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image(
            image: AssetImage('assets/images/background.png'),
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Pick who goes first?',
                  style: TextStyle(color: AppColors.whiteColor, fontSize: 24),
                ),
                SizedBox(height: 12,),
                Row(
                  spacing: 15,
                  // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    PlayerSymbol(symbol: 'x',onPressed: () {
                  Navigator.pushNamed(context, GameScreen.routeName ,
                      arguments: GameScreenArgs(player1Symbol:'x' , player2Symbol: 'o')
                  );
                    },),
                    PlayerSymbol(symbol: 'o',onPressed: () {
                      Navigator.pushNamed(context, GameScreen.routeName,
                          arguments:GameScreenArgs(player1Symbol: 'o', player2Symbol: 'x') );

                    },),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
