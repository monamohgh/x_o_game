import 'package:flutter/material.dart';

class HotelName extends StatelessWidget {
  String hotelName;
  double borderRadius;
  double verticalPadding;
  HotelName({required this.hotelName,this.borderRadius=40,this.verticalPadding=8});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: verticalPadding),
      // alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Color(0xff024383),
        borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
      ),
      child: Text(
        hotelName,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

  }
}
