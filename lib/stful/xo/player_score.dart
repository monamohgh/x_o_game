import 'package:flutter/material.dart';

import 'app_colors.dart';

class PlayerScore extends StatelessWidget {
  String playerName;
  int score;
   PlayerScore({required this.playerName,required this.score});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
        playerName,
          style: TextStyle(
            fontSize: 24,
            color: AppColors.darkBlackColor,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        Text(
          'Score: $score',
          style: TextStyle(
            fontSize: 24,
            color: AppColors.darkBlackColor,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
