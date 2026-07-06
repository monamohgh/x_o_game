import 'package:flutter/material.dart';
typedef OnPlayerClick=void Function(int);//defined type =>OnPlayerClick
class BoardTile extends StatelessWidget {
  String symbol;
  int index;//it is unique
  OnPlayerClick onPlayerClick;
  BoardTile({required this.symbol,required this.onPlayerClick,required this.index});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () {
          //todo: click
          onPlayerClick(index);
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: symbol.isEmpty
              ? SizedBox() //Container()
              : Image(image: AssetImage('assets/images/$symbol.png')),
        ),
      ),
    );
  }
}
