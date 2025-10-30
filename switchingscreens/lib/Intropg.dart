import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:switchingscreens/main.dart';
class IntroPg extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Intro"),

      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Text("Welcome!!!", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
        FaIcon(FontAwesomeIcons.faceSmile, size: 50),
          SizedBox.square(dimension: 20,),
          ElevatedButton(
              onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) {
              return Homepg();
            },
            ),


            );
          },

              child: Text("Next", style: TextStyle(fontSize: 30),),
          ),
        ],
        ),
      ),
    );
  }

}