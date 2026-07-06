import 'package:first_flutter_project/stful/Calculator/calculator_button.dart';
import 'package:first_flutter_project/stful/Calculator/calculator_colors.dart';
import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  static const String routeName = 'calculator_screen';

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String resText = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CalculatorColors.backgroundColor,
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                alignment: Alignment.centerRight,
                child: Text(
                  resText,
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: CalculatorColors.whiteColor,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        Expanded(
                          child: Row(
                            // spacing: 20,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CalculatorButton(
                                onButtonClick: onClearClick,
                                text: 'Ac',
                                backgroundColor:
                                    CalculatorColors.lightGrayColor,
                                textColor: CalculatorColors.whiteColor,
                              ),
                              CalculatorButton(
                                onButtonClick: onBackSpaceClick,
                                text: '>',
                                isIcon: true,
                                backgroundColor:
                                    CalculatorColors.lightGrayColor,
                                textColor: CalculatorColors.whiteColor,
                              ),
                              CalculatorButton(
                                onButtonClick: onOperatorClick,

                                text: '/',
                                backgroundColor: CalculatorColors.darkBlueColor,
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            // spacing: 20,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CalculatorButton(
                                text: '7',
                                onButtonClick: onDigitClick,
                              ),
                              CalculatorButton(
                                text: '8',
                                onButtonClick: onDigitClick,
                              ),
                              CalculatorButton(
                                text: '9',
                                onButtonClick: onDigitClick,
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            // spacing: 20,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CalculatorButton(
                                text: '4',
                                onButtonClick: onDigitClick,
                              ),
                              CalculatorButton(
                                text: '5',
                                onButtonClick: onDigitClick,
                              ),
                              CalculatorButton(
                                text: '6',
                                onButtonClick: onDigitClick,
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            // spacing: 20,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CalculatorButton(
                                text: '1',
                                onButtonClick: onDigitClick,
                              ),
                              CalculatorButton(
                                text: '2',
                                onButtonClick: onDigitClick,
                              ),
                              CalculatorButton(
                                text: '3',
                                onButtonClick: onDigitClick,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10),
                        Expanded(
                          child: Row(
                            // spacing: 20,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CalculatorButton(
                                text: '0',
                                flex: 2,
                                onButtonClick: onDigitClick,
                              ),
                              CalculatorButton(
                                text: '.',
                                onButtonClick: onDigitClick,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CalculatorButton(
                          text: '*',
                          backgroundColor: CalculatorColors.darkBlueColor,
                          flex: 2,
                          onButtonClick: onOperatorClick,
                        ),
                        CalculatorButton(
                          text: '-',
                          backgroundColor: CalculatorColors.darkBlueColor,
                          flex: 2,
                          onButtonClick: onOperatorClick,
                        ),
                        CalculatorButton(
                          text: '+',
                          backgroundColor: CalculatorColors.darkBlueColor,
                          flex: 3,
                          onButtonClick: onOperatorClick,
                        ),
                        CalculatorButton(
                          text: '=',
                          backgroundColor: CalculatorColors.lightBlueColor,
                          textColor: CalculatorColors.whiteColor,
                          flex: 3,
                          onButtonClick: onEqualClick,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onDigitClick(String text) {
    if(text=='.'&& resText.contains('.')){
      return;
    }
    resText += text; // string concatenation
    setState(() {});
    print(resText);
  }

  String lhs = ''; //left hand side
  String operator = '';

  void onOperatorClick(String clickedOperator) {
    if (operator.isEmpty) {
      lhs = resText;
    } else {
      String rhs = resText;
      lhs = calculate(lhs, operator, rhs);
    }
    operator = clickedOperator;
    resText = '';
    setState(() {});
  }

  void onEqualClick(String text) {
    String rhs = resText;
    resText = calculate(lhs, operator, rhs);
    lhs = '';
    operator = '';
    setState(() {});
  }
void onBackSpaceClick(String text){
    if(resText.isEmpty){
      return;
    }
    resText=resText.substring(0,resText.length-1);
    setState(() {
    });

}
  void onClearClick(String text) {
    resText = '';
    lhs = '';
    operator = '';
    setState(() {});
  }

  String calculate(String lhs, String operator, String rhs) {
    // to convert string to double
    double num1 = double.parse(lhs);
    double num2 = double.parse(rhs);
    double res = 0.0;
    if (operator == '+') {
      res = num1 + num2;
    } else if (operator == '-') {
      res = num1 - num2;
    } else if (operator == '*') {
      res = num1 * num2;
    } else if (operator == '/') {
      res = num1 / num2;
    }
    // convert res from double to string
    return res.toString();
  }
}
