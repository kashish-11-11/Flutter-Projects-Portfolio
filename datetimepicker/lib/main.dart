import 'package:flutter/material.dart';
import "package:intl/intl.dart";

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
    var time = DateTime.now();
    return Scaffold(
      appBar: AppBar(
        title: Text("HomePage"),
      ),
      //Date time Format
      body:

 Center(
   child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: EdgeInsets.only(bottom: 10),
            child: Text("Select date", style: TextStyle(fontSize: 30 ) )),

// DATE SELECTOR
ElevatedButton( onPressed:() async{
    DateTime? datePicked = await showDatePicker(

        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2020),
        lastDate: DateTime(2026),
    );
      if(datePicked != null){
        print("Date Selected : ${datePicked.year}");
    }

  },

  child: Text("Show", style: TextStyle(fontSize: 25)),


   ),


        // TIME SELECTOR
        ElevatedButton (onPressed:() async{
         TimeOfDay? pickedTime = await showTimePicker(context: context,
              initialTime: TimeOfDay.now(),
            initialEntryMode: TimePickerEntryMode.input
          );
         if(pickedTime != null){
          for(int i =0;i< 10;i++){
            print("Selected time : $pickedTime");
          }
         }
        },
child: Text("Select time", style: TextStyle(fontSize: 25)),
        ),
   ],
 ),



 ),

    );
  }
}
