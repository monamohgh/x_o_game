import 'package:first_flutter_project/home/category_screen.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  static const String routeName = 'register_screen';

  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text('RegisterScreen',),
          centerTitle: true,

        ),
        body: ElevatedButton(onPressed: () {
          //todo:go to category
          Navigator.pushNamed(context, CategoryScreen.routeName);
        },
            child: Text('category', style: TextStyle(color: Colors.green),)),

    );
  }
}
