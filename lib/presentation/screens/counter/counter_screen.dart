import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}


class _CounterScreenState extends State<CounterScreen> {

  int counterClick = 0;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: const Text('Counter Screen'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$counterClick', style: const TextStyle(fontSize: 160, fontWeight: FontWeight.w100),),
            //Text( (counterClick == 1) ? 'click' : 'clicks', style: TextStyle(fontSize: 25))
            Text('click${counterClick == 1 ? '' : 's'}', style: TextStyle(fontSize: 25))
          ],
        )
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          setState(() {
          counterClick++;
          });
        },
        child: const Icon(Icons.plus_one),
        ),



    );
  }
}
