import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  static const String routeName = 'counter_screen';

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text('Counter Screen'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$counter',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),


            FloatingActionButton(onPressed: () {
              print(counter);
              setState(() {
                counter++;
              });
            }, child: const Icon(Icons.add)),
            SizedBox(height: 10,),
            FloatingActionButton(onPressed: () {
              print(counter);
              setState(() {
                counter--;
              });
            }, child:const Icon(Icons.remove)),

          ],
        ),
      ),
    );
  }
}
