import 'package:flutter/material.dart';

class CounterTemperaturaScreen extends StatefulWidget {
  const CounterTemperaturaScreen({super.key});

  @override
  State<CounterTemperaturaScreen> createState() => _CounterTemperaturaScreenState();
}


class _CounterTemperaturaScreenState extends State<CounterTemperaturaScreen> {

  int counterClick = 20;

  @override
  Widget build(BuildContext context) {
    
    final Color textColor = (counterClick > 30) ? Colors.red :
              (counterClick < 15) ? Colors.blue : Colors.black;

    return  Scaffold(
      appBar: AppBar(
        title: const Text('Temperatura Screen'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$counterClick C', 
            style: TextStyle(
              fontSize: 80,
              color: textColor,
            ),),
          ],
        )
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CustomButton(icon: Icons.whatshot,
          onPressed: () {
            setState(() {
              if (counterClick <=38){
                counterClick = counterClick + 2 ;
              }
              
            });
          },),

          SizedBox(height: 12,),

          CustomButton(icon: Icons.ac_unit,
          onPressed: () {
            setState(() {
              if(counterClick == 0){return;}
              counterClick = counterClick - 2;
            });
          },),

          SizedBox(height: 12,),

          CustomButton(icon: Icons.refresh,
           onPressed:() {
             setState(() {
               counterClick = 20;
             });
           },)
        ],
      )



    );
  }
}

class CustomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const CustomButton({
    super.key, 
    required this.icon, 
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
    onPressed: onPressed,
    child: Icon(icon),
    );
  }
}
