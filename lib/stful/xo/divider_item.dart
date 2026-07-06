import 'package:flutter/material.dart';

import 'app_colors.dart';

class DividerItem extends StatelessWidget {
double width;
double height;
DividerItem({this.height=double.infinity,this.width=double.infinity});
  @override
  Widget build(BuildContext context) {
    return  Container(
      color: AppColors.darkBlackColor,
      height: height,
      width: width
    );
  }
}
