import 'package:first_flutter_project/stful/Calculator/calculator_colors.dart';
import 'package:flutter/material.dart';
typedef OnButtonClick=void Function(String);// To warn me in compile time if I pass a different type
class CalculatorButton extends StatelessWidget {
  String text;
  Color? textColor;
  Color? backgroundColor;
  int? flex;
  bool isIcon;
  OnButtonClick onButtonClick;
  CalculatorButton({required this.text,this.textColor,this.backgroundColor,this.flex,this.isIcon=false,required this.onButtonClick});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex??1,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12,horizontal: 8),
        child: FloatingActionButton(
          backgroundColor: backgroundColor??CalculatorColors.darkGreyColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(16)
          ),
          onPressed: () {
            //todo: click
            onButtonClick(text);
          },
          child:isIcon? Icon(Icons.backspace_outlined,color: CalculatorColors.whiteColor,)
         : Text(text,style: TextStyle(
              fontSize:32,
              fontWeight: FontWeight.w500
              ,color: textColor??CalculatorColors.lightBlueColor//default value
          ),),
        ),
      ),
    );
  }
}
