import 'package:first_flutter_project/model/game_screen_args.dart';
import 'package:first_flutter_project/stful/xo/app_colors.dart';
import 'package:first_flutter_project/stful/xo/board_tile.dart';
import 'package:first_flutter_project/stful/xo/divider_item.dart';
import 'package:first_flutter_project/stful/xo/player_symbol.dart';
import 'package:flutter/material.dart';
import 'player_score.dart';

class GameScreen extends StatefulWidget {
  static String routeName = 'game_screen';

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  List<String> boredState = [
    '', '', '',
    '', '', '',
    '', '', ''
  ];
    int player1Score=0;
  int player2Score=0;
  String title='Player 1’s Turn';
   late GameScreenArgs args;
  @override
  Widget build(BuildContext context) {
    ///عشان استقبل داتا من شاشة تانية
     args=ModalRoute.of(context)?.settings.arguments as GameScreenArgs;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.lightBlueColor, AppColors.darkBlueColor],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(44),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      PlayerScore(playerName: 'Player1 (${args.player1Symbol})', score: player1Score),
                      PlayerScore(playerName: 'Player2 (${args.player2Symbol})', score: player2Score),
                      FloatingActionButton(onPressed: (){reset();},child: Text('Reset',style: TextStyle(color: Colors.red,fontSize: 20),),shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16),),backgroundColor: Colors.white,)
                    ],
                  ),
                ),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 36,
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(44),
                      color: AppColors.whiteColor,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                BoardTile(
                                  symbol: boredState[0],
                                  index: 0,
                                  onPlayerClick: OnPlayerClick,
                                ),
                                DividerItem(width: 2),
                                BoardTile(
                                  symbol: boredState[1],
                                  index: 1,
                                  onPlayerClick: OnPlayerClick,
                                ),
                                DividerItem(width: 2),
                                BoardTile(
                                  symbol: boredState[2],
                                  index: 2,
                                  onPlayerClick: OnPlayerClick,
                                ),
                              ],
                            ),
                          ),
                          DividerItem(height: 2),
                          Expanded(
                            child: Row(
                              children: [
                                BoardTile(
                                  symbol: boredState[3],
                                  index: 3,
                                  onPlayerClick: OnPlayerClick,
                                ),
                                DividerItem(width: 2),
                                BoardTile(
                                  symbol: boredState[4],
                                  index: 4,
                                  onPlayerClick: OnPlayerClick,
                                ),
                                DividerItem(width: 2),
                                BoardTile(
                                  symbol: boredState[5],
                                  index: 5,
                                  onPlayerClick: OnPlayerClick,
                                ),
                              ],
                            ),
                          ),
                          DividerItem(height: 2),
                          Expanded(
                            child: Row(
                              children: [
                                BoardTile(
                                  symbol: boredState[6],
                                  index: 6,
                                  onPlayerClick: OnPlayerClick,
                                ),
                                DividerItem(width: 2),
                                BoardTile(
                                  symbol: boredState[7],
                                  index: 7,
                                  onPlayerClick: OnPlayerClick,
                                ),
                                DividerItem(width: 2),
                                BoardTile(
                                  symbol: boredState[8],
                                  index: 8,
                                  onPlayerClick: OnPlayerClick,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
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

  /*
* 0 => x
* 1 => o
* 2 => x
* 3 => o
* 4 => x
* 5 => o
* 6 => x
* 7 => o
* 8 => x
* */
  int counter = 0;

  void OnPlayerClick(int index) {
    if (boredState[index].isNotEmpty) {
      return;
    }
    setState(() {
      if (counter % 2 == 0) {
        //todo: turn x
        boredState[index] = args.player1Symbol; //updated
        title='Player 2’s Turn';
      } else {
        //todo: turn o
        boredState[index] = args.player2Symbol;
        title='Player 1’s Turn';

      }
      counter++;
      if (checkWinner(args.player1Symbol)) {
        title='Player 1 Win';
        // 1. زيادة سكور اللاعب الأول
        player1Score++;
        // 2. إظهار الديلوغ بعد انتهاء الـ Frame الحالي لتجنب مشاكل الـ Context
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showDialog(
            context: context,
            barrierDismissible: false, // يمنع إغلاق الديلوغ بالضغط خارجه
            builder: (context) => AlertDialog(
              title: const Text('The winner is :'),
              content: const Text('Player 1 🏆',style: TextStyle(fontSize: 30),),
              actions: [
                TextButton(
                  onPressed: () {
                    // إغلاق الديلوغ
                    Navigator.of(context).pop();
                    // إعادة تهيئة البورد لبدء جيم جديد
                    setState(() {
                      initBoard();
                    });
                  },
                  child: const Text('Play Again',style: TextStyle(color: Colors.black),),
                ),
              ],
            ),
          );
        });
      }
      else if (checkWinner(args.player2Symbol)) {
        title='Player 2 Win';

        // 1. زيادة سكور اللاعب الثاني
        player2Score++;
        // 2. إظهار الديلوغ بعد انتهاء الـ Frame الحالي لتجنب مشاكل الـ Context
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showDialog(
            context: context,
            barrierDismissible: false, // يمنع إغلاق الديلوغ بالضغط خارجه
            builder: (context) => AlertDialog(
              title: const Text('The winner is :'),
              content: const Text('Player 2 🏆',style: TextStyle(fontSize: 30)),
              actions: [
                TextButton(
                  onPressed: () {
                    // إغلاق الديلوغ
                    Navigator.of(context).pop();
                    // إعادة تهيئة البورد لبدء جيم جديد
                    setState(() {
                      initBoard();
                    });
                  },
                  child: const Text('Play Again',style: TextStyle(color: Colors.black),),
                ),
              ],
            ),
          );
        });
      }
      else if (counter==9) {
        title='None of Players Win';
        // 2. إظهار الديلوغ بعد انتهاء الـ Frame الحالي لتجنب مشاكل الـ Context
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showDialog(
            context: context,
            barrierDismissible: false, // يمنع إغلاق الديلوغ بالضغط خارجه
            builder: (context) => AlertDialog(
              content: const Text('No one won',style: TextStyle(fontSize: 30)),
              actions: [
                TextButton(
                  onPressed: () {
                    // إغلاق الديلوغ
                    Navigator.of(context).pop();
                    // إعادة تهيئة البورد لبدء جيم جديد
                    setState(() {
                      initBoard();
                    });
                  },
                  child: const Text('Play Again',style: TextStyle(color: Colors.black),),
                ),
              ],
            ),
          );
        });
      }
    });
  }

  bool checkWinner(String symbol) {
    //todo:check Rows
    // if (boredState[0] == symbol &&
    //     boredState[1] == symbol &&
    //     boredState[2] == symbol) {
    //   return true;
    // }
    // if (boredState[3] == symbol &&
    //     boredState[4] == symbol &&
    //     boredState[5] == symbol) {
    //   return true;
    // }
    // if (boredState[6] == symbol &&
    //     boredState[7] == symbol &&
    //     boredState[8] == symbol) {
    //   return true;
    // }
    for(int i=0;i<9;i+=3){
      if(boredState[i]==symbol&&
          boredState[i+1]==symbol&&
          boredState[i+2]==symbol
      ){
        return true;
      }
    }
    //todo:check Columns
    // if (boredState[0] == symbol &&
    //     boredState[3] == symbol &&
    //     boredState[6] == symbol) {
    //   return true;
    // }
    // if (boredState[1] == symbol &&
    //     boredState[4] == symbol &&
    //     boredState[7] == symbol) {
    //   return true;
    // }
    // if (boredState[2] == symbol &&
    //     boredState[5] == symbol &&
    //     boredState[8] == symbol) {
    //   return true;
    // }
    for(int i=0;i<3;i++){
      if(boredState[i]==symbol&&
          boredState[i+3]==symbol&&
          boredState[i+6]==symbol
      ){
        return true;
      }

    }
    //todo:check diagonal
    if (boredState[0] == symbol &&
        boredState[4] == symbol &&
        boredState[8] == symbol) {
      return true;
    }
    if (boredState[2] == symbol &&
        boredState[4] == symbol &&
        boredState[6] == symbol) {
      return true;
    }
    return false;

  }
  void initBoard(){
    boredState = [
      '', '', '',
      '', '', '',
      '', '', ''
    ];
    counter=0;
    title='Player 1’s Turn';
   setState(() {

   });
  }

  void reset() {
    initBoard();
    player1Score=0;
    player2Score=0;
  }
}
