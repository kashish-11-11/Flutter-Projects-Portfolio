import 'package:flutter/material.dart';

void main (){
  runApp(FlutterApp());
}
class FlutterApp extends StatelessWidget {
@override
  Widget build(BuildContext context) {
   return MaterialApp(
     title: "flutterApp",
     debugShowCheckedModeBanner: false ,
     theme: ThemeData(
       primarySwatch: Colors.blue,
     ),
home: Homepg(),
   );
  }
}
class Homepg extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       title: Text("Homepage"),

     ),
     body: Container(
       color: Colors.yellowAccent,
       child: Center(
         child: Container(
           height: 150,
           width: 150,

           decoration: BoxDecoration(
             color: Colors.purpleAccent,

boxShadow:[ BoxShadow(
  blurRadius: 21,
  color: Colors.white10,

),
           ],
    shape: BoxShape.circle,

           ),
         ),
       ),

     ),

   );

  }
}

