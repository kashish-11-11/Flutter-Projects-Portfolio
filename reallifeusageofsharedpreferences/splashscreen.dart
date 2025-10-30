import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:real_life_usage_of_shared_preferences/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Loginpg.dart';

class splashpg extends StatefulWidget{
  @override
  State<splashpg> createState() => splashpgState();
}

class splashpgState extends State<splashpg> {
static const String KEYLOGIN = "Login";
  @override
  void initState() {

    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
body:
Center(
  child: Column(

    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Image.asset("assets/images/img.png"),
      Text("Curasoul", style: TextStyle(fontSize: 30),),

    ],
  ),
),

    );
    throw UnimplementedError();


  }

  void whereToGo()async{
    var pref =await SharedPreferences.getInstance()
var isloggedin = pref.getBool(KEYLOGIN) ;


    Timer(Duration(seconds: 4), (){
      if(isloggedin !=null) {
        if (isloggedin == true) {
          Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) {
            return Homepg();
          }),
          );
        }
        else {
          Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) {
            return loginpg();
          }),
          );
        }
      }
        else{
        Navigator.pushReplacement(context,MaterialPageRoute(builder:(context){
          return loginpg();
        }),
        );
      }


    });
  }

  }

