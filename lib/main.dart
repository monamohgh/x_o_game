import 'package:first_flutter_project/home/category_screen.dart';
import 'package:first_flutter_project/home/register_screen.dart';
import 'package:first_flutter_project/login/login_screen.dart';
import 'package:first_flutter_project/stful/Calculator/calculator.dart';
import 'package:first_flutter_project/stful/counter_screen.dart';
import 'package:first_flutter_project/stful/xo/game_screen.dart';
import 'package:first_flutter_project/stful/xo/player_screen.dart';
import 'package:flutter/material.dart';

import 'home/home_screen.dart';
///Material => Design concept => Android
///Cupertino => Design concept => Ios
///Widget => Parent
///Stateless Widget
///Stateful Widget
///runApp take object from Widget
/// Widget app=Widget();
///           =Stateless Widget
///           =Stateful Widget
///---------------------------------
///MaterialApp =>Root Element =>Application
///Scaffold => Root Element =>Screen
///return => ;
///to create widget:
///class extends (Stateless & Stateful)Widget
///------------------------------
///Map<key,value> mapName={
/// key : value
///}
///Map <int,String>map={
/// 1000: 'Mariam',
/// 2000: 'Ahmed'
///}
///map[key]=value;
///map[1000]=Mariam
///routes take map:
///routes{
///key (String) : value(function without name or type)
/// 'Login'     :   (context)
///}
void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: LoginScreen(),
      initialRoute: PlayerScreen.routeName,
      routes: {
        LoginScreen.routeName:(context)=>LoginScreen(),
        HomeScreen.routeName :(context)=>HomeScreen(),
        CategoryScreen.routeName:(context)=>CategoryScreen(),
        RegisterScreen.routeName:(context)=>RegisterScreen(),
        CounterScreen.routeName:(context)=>CounterScreen(),
        Calculator.routeName:(context)=>Calculator(),
        PlayerScreen.routeName:(context)=>PlayerScreen(),
        GameScreen.routeName:(context)=>GameScreen(),
      },
    );
  }

}