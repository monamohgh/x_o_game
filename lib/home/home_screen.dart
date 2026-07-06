import 'package:first_flutter_project/home/register_screen.dart';
import 'package:first_flutter_project/login/login_screen.dart';
import 'package:first_flutter_project/model/hotel.dart';
import 'package:flutter/material.dart';
import 'hotel_name.dart';
import 'hotel_widget.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName='home_screen';
  /// to use the Hotel  model(data class) we create object from it
  /// the list have object from Hotel type
  List<Hotel> hotelList = [];

  /// to add 1000 hotel in the list
  /// calling the method inside the constructor
  HomeScreen() {
    addHotel();
  }

  void addHotel() {
    for (int i = 0; i < 1000; i++) {
      hotelList.add(
        Hotel(image: 'assets/images/Nile.png', name: 'hotel num$i'),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
      ),
      body: SafeArea(
        child: Padding(
          padding:  const EdgeInsets.all(16),
          child: Column(
            children: [
              ElevatedButton(onPressed: (){
                //todo:back to register screen
                Navigator.pushNamed(context, RegisterScreen.routeName);
              },
                  child: Text('register',style: TextStyle(color: Colors.green),)),
              ElevatedButton(onPressed: (){
                //todo:back to register screen
                Navigator.popAndPushNamed(context, RegisterScreen.routeName);
                // go to the next and delete the current
              },
                  child: Text('pubAndPushNamed',style: TextStyle(color: Colors.green),)),

              Expanded(
                child: GridView.builder(
                itemBuilder: (context, index) => HotelWidget(
                  image: hotelList[index].image,
                  hotelName: hotelList[index].name,
                ),
                itemCount: hotelList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,//horizontal
                  crossAxisSpacing: 10,// vertical
                  childAspectRatio: 1/1,// width/height

                ),
                            ),
              ),


            ],
          )
        ),
      ),
    );
  }

  HotelWidget mapToHotel(Hotel hotel) {
    return HotelWidget(image: hotel.image, hotelName: hotel.name);
  }

  HotelWidget builtHotelItems(BuildContext context, int index) {
    return HotelWidget(
      image: hotelList[index].image,
      hotelName: hotelList[index].name,
    );
  }
}
