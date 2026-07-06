import 'package:first_flutter_project/home/home_screen.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName='login_screen';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.teal,
        title: Text(
          'Login Screen',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            //todo:navigate to home screen
            Navigator.pushNamed(context, HomeScreen.routeName);
            // Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
            // Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => HomeScreen(),));
            // Navigator.pushNamedAndRemoveUntil(context, HomeScreen.routeName, (route) => false,);
          },
          child: Text(
            'Login ',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
        ),
      ),
    );
  }
}
