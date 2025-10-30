import 'package:flutter/material.dart';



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
var _width = 300.0;

var _height = 150.0;
var flag = true;
var bgcolor = Colors.greenAccent;
  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar:  AppBar(
          title: Text("Clip Rrect and Foo Animations"),
        ),
        body:


        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              AnimatedContainer(duration: Duration(seconds: 4),
                width: _width,
curve: Curves.bounceIn,

                height: _height ,
              color: bgcolor,
              ),
              ElevatedButton(onPressed: (){

                setState(() {
                  if(flag == true) {
                    _width = 200.0;
                    _height = 100.0;
                    bgcolor = Colors.redAccent;
                    flag = false;
                  }
                  else
                    {
                  _width = 300.0;
bgcolor = Colors.greenAccent;
                  _height = 150.0;
                      flag = true;
                    }
                });
                },
                  child: Text("Animate")),
            ],
          ),
        ),





                         //CLIPRRECT
    // Center(
    //   child: Container(
    //
    //     child: ClipRRect(
    //
    //             borderRadius: BorderRadius.only(topLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
    //
    //               child: Image.asset("assets/images/animegirl.jpg", fit: BoxFit.fill, height: 200,
    //                 width: 300,
    //                 ),
    //     ),
    //   ),
    // ),



    );

  }
}



