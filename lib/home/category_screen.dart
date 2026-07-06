import 'package:first_flutter_project/home/home_screen.dart';
import 'package:first_flutter_project/login/login_screen.dart';
import 'package:flutter/material.dart';

class CategoryScreen extends StatelessWidget {
  static const String routeName='category_screen';
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text('CategoryScreen',),
        centerTitle: true,

      ),
      body: ElevatedButton(onPressed: () {
        //todo:back to login screen
        //Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginScreen(),), (route) => false,);
        // Navigator.pushNamedAndRemoveUntil(context, LoginScreen.routeName, (route) => false,);
        Navigator.popUntil(context , (route) => route.settings.name==LoginScreen.routeName);
      },
          child: Text('backUntill Login', style: TextStyle(color: Colors.green),)),

    );
  }
}
