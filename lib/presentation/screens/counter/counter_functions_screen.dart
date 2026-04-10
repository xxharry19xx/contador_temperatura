import 'package:flutter/material.dart';

class CounterFunctionsScreen extends StatefulWidget {
  const CounterFunctionsScreen({super.key});

  @override
  State<CounterFunctionsScreen> createState() => _CounterFunctionsScreenState();
}


class _CounterFunctionsScreenState extends State<CounterFunctionsScreen> {

  int counterClick = 0;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: const Text('Counter Functions'),
        centerTitle: true,
        actions: [
          IconButton(
          icon: Icon(Icons.refresh_rounded),
          onPressed: (){
            setState(() {
              counterClick = 0;
            });
          },)
        ],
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
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [

          //button para refrescar
          CustomButton(icon:Icons.refresh_outlined,
            onPressed: (){
              setState(() {
                counterClick = 0;
              });
            },),

          const SizedBox(height: 15,),
          
          //button para aumentar
          CustomButton(icon:Icons.plus_one,
            onPressed: (){
              setState(() {
                counterClick++;
              });
            },),

          const SizedBox(height: 15,),

          //button para desminuir
          CustomButton(icon:Icons.exposure_minus_1_outlined,
            onPressed: () {
              setState(() {
                if (counterClick > 0){
                counterClick--;
                }
              });
            },),
          ],
      )



    );
  }
}

class CustomButton extends StatelessWidget {

  final IconData icon;
  final VoidCallback? onPressed;
  
  const CustomButton({
    super.key, 
    required this.icon, 
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: StadiumBorder(),
        onPressed: onPressed,
    child: Icon(icon),
    );
  }
}
