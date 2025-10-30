
import 'package:flutter/material.dart';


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
      home: Homepg(),
    );
  }
}


class Homepg extends StatelessWidget{

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar: AppBar(
          title: Text("HomePage"),
        ),

        body:

//SQUARE SIZED BOX
    SizedBox.square(
      dimension: 300,
      child:
      ElevatedButton(onPressed: () {
       print("kjk");
      },
        child:Text("jkdddddddddddddddddddd"),
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.purpleAccent,
          backgroundColor: Colors.lightBlueAccent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(0)),
          ),
        ),
      ),
    ),


                                   // *-*-*-*-*-*-*

        //EXPAND SIZED BOX
//             ConstrainedBox(constraints: BoxConstraints(
//               minHeight:40,
//               minWidth: 100,
//               maxHeight: 100,
//               maxWidth: 200,
//             ),
//         child: SizedBox.expand(
//
//          child: ElevatedButton(onPressed:(){
//            print("Clicked!!!");
//
//          },
//          child: Text("Click me" , style: TextStyle(fontSize: 30),),
// style: ElevatedButton.styleFrom(
//   backgroundColor: Colors.lightBlue,
//   foregroundColor: Colors.black,
//
// )
//         ),
//             ),
//
//             ),

                             // *-*-*-*-*-*-*



        //WRAP WIDGET
//        Wrap(
// direction: Axis.vertical,
//            spacing: 10,
//            runSpacing: 10,
//            children: [
//              Container(
//                width: 100,
//                height: 100,
//                color: Colors.blue,
//              ),
//              Container(
//                width: 100,
//                height: 100,
//                color: Colors.lightGreenAccent,
//              ),
//              Container(
//                width: 100,
//                height: 100,
//                color: Colors.red,
//              ),
//              Container(
//                width: 100,
//                height: 100,
//                color: Colors.indigo,
//              ),
//              Container(
//                width: 100,
//                height: 100,
//                color: Colors.yellow,
//              ),
//              Container(
//                width: 100,
//                height: 100,
//                color: Colors.black,
//              ),
//              Container(
//                width: 100,
//                height: 100,
//                color: Colors.pink,
//              ),
//              Container(
//                width: 100,
//                height: 100,
//                color: Colors.lightGreenAccent,
//              ),
//              Container(
//                width: 100,
//                height: 100,
//                color: Colors.orange,
//              ),
//            ],
//          ),



    );
  }
}


