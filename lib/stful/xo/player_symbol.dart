import 'package:first_flutter_project/stful/xo/player_screen.dart';
import 'package:flutter/material.dart';

import 'game_screen.dart';

class PlayerSymbol extends StatelessWidget {
String symbol;
VoidCallback onPressed;
PlayerSymbol({required this.symbol,required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed:onPressed,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.all(30),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      child: Image(image: AssetImage('assets/images/$symbol.png')),
    );
  }
}
