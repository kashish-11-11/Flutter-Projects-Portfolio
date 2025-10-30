import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';




void main (){
  runApp(FlutterApp());
}
class FlutterApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "FlutterApp",
      debugShowCheckedModeBanner: false  ,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Homepg(),
    );
  }
}


class Homepg extends StatefulWidget {
  @override
  State<Homepg> createState() => _HomepgState();
}

class _HomepgState extends State<Homepg> {
var namecontroller = TextEditingController();
var namevalue = "No value saved";
@override
  void initState() {

    super.initState();
    getValue();
    
  }

  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Shared Preferences"),
        ),
        body:
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 280,
                height: 40,
                child: TextField(
                  controller: namecontroller,
                  decoration: InputDecoration(
                      hintText: "Name",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20)),

                      )
                  ),
                ),
              ),
              ElevatedButton(onPressed: () async {
                var name = namecontroller.text.toString();
                var pref = await SharedPreferences.getInstance();
                pref.setString("Name", name);
              },
                  child: Text("Save")),
              Text(namevalue),

            ],
          ),
        )


    );
  }
void getValue() async {
  var pref = await SharedPreferences.getInstance();
  var getName = pref.getString("Name");

  namevalue = getName != null ? getName : "No value saved";
  setState(() {

  });
}
}




