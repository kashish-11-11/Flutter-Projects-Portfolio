import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class nextpg extends StatelessWidget {
  var nameFromHome ;
  nextpg (this.nameFromHome);
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: Text("next page : Profile"),

    ),
    body:
    Container(
        height: double.infinity,
        width: double.infinity,
        color: Colors.lightBlueAccent,
        child: Center(child: Text("Welcome $nameFromHome!!!", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold))),

    ),
  );
  }
}