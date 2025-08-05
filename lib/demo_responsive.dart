import 'package:flutter/material.dart';

class DemoResponsive extends StatelessWidget {
  const DemoResponsive({super.key});

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;

    return Scaffold(body: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      Container(
        color: Colors.red,
        height: 200,
        width: 200,
      ),
      SizedBox(height: 20,),
      Container(
        color: Colors.blue,
        height: screenSize.height*0.5,
        width: screenSize.width*0.3,
      ),
    ]),);
  }
}
