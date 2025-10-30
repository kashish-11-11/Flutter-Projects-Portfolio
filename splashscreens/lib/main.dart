import 'package:flutter/material.dart';
import 'package:splashscreens/next_pg.dart';
import 'package:splashscreens/splash_screens.dart';


void main (){
  runApp(FlutterApp());
}
class FlutterApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "flutterApp",
      debugShowCheckedModeBanner: false  ,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: splashScreen(),
    );
  }
}


class Homepg extends StatelessWidget {
  var name = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        title: Text("Switching Screens"),
      ),
      body:
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Enter ur name below", style: TextStyle(fontSize: 20),),
SizedBox.square(dimension: 10,),
Center(
  child: Container(
    height: 30,
    width: 160,
    child: TextField(

      controller: name,
    decoration: InputDecoration(
hintText: "Name",

      border: OutlineInputBorder(

        borderRadius: BorderRadius.circular(0),

      ),
    ),

    ),
  ),
),
            SizedBox.square(dimension: 60,),

            ElevatedButton(onPressed: (){
              Navigator.push(context,MaterialPageRoute(builder: (context) {

                return nextpg(name.text.toString());
              },
                ),
              );
            },

              child: Text("My Profile", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),),
            style: ElevatedButton.styleFrom(
              elevation: 8,
              shadowColor: Colors.purpleAccent,

              backgroundColor: Colors.greenAccent,
            ),
            ),
          ],
        ),

      ),

    );

  }
}



