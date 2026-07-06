import 'package:flutter/material.dart';

import 'hotel_name.dart';

class HotelWidget extends StatelessWidget {
String image;
String hotelName;
HotelWidget({required this.image,required this.hotelName});
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Image(image: AssetImage(image,)
          ,fit: BoxFit.fill,
          width: double.infinity,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 10),
          child: HotelName(hotelName: hotelName,),
        )
      ],
    );
  }
}
