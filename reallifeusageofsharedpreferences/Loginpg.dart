import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:real_life_usage_of_shared_preferences/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'splashscreen.dart';
class loginpg extends StatelessWidget{
  var emailcontroller = TextEditingController();
  var passcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Login page"),
      ),
      body:
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(FontAwesomeIcons.person),
          SizedBox(
            height: 40,
            width: 140,
            child: TextField(
              controller: emailcontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(30)),

                ),
              ),
            ),
          ),
            SizedBox(
              height: 40,
              width: 140,
              child: TextField(
                controller: passcontroller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(30)),

                  ),
                ),
              ),
            ),
            ElevatedButton(onPressed: (){
//If login successfully(all creds r correct
var pref = SharedPreferences.getInstance();
pref.setBool(splashpgState.KEYLOGIN , true);
//If
Navigator.push(context, MaterialPageRoute(builder: (context){
  return Homepg();

}));

            },
                child:Text("Login")),

        ],),
      ),
    );
    throw UnimplementedError();
  }

}