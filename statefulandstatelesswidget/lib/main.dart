import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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


class Homepg extends StatefulWidget {

  @override
  State<Homepg> createState() => _HomepgState();
}

class _HomepgState extends State<Homepg> {
  var input1 = TextEditingController();
  var input2 = TextEditingController();
  var count = 0;
  var result = "";

@override
  Widget build(BuildContext context) {
  return Scaffold(
   appBar:  AppBar(
      title: Text("Arithmetic operations app"),
    ),
body:
      Center(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                height: 50,
              width: 150,
                  child: TextField(

                    controller: input1 ,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "Enter a no" ,

                  filled: true,
                  fillColor: Colors.blue,
                 border: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(20),
                   borderSide: BorderSide(
                     color: Colors.black,

                   ),
                 ),

                    ),



                  ),
            ),
                SizedBox.square(
                  dimension: 45,
                ),
                Container(
                  height: 50,
                  width: 150,
                  child: TextField(

                    controller: input2 ,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "Enter a no" ,

                      filled: true,
                      fillColor: Colors.blue,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(
                          color: Colors.black,

                        ),
                      ),

                    ),



                  ),
                ),
],
      ),
SizedBox.square(
  dimension: 60,
),

                Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                        ElevatedButton(

                          onPressed:(){
                            var no1 = int.parse(input1.text.toString());
                            var no2 = int.parse(input2.text.toString());
                            var sum = no1 + no2;
                            result ="The sum of $no1 and $no2 is $sum" ;
                            setState(() {

                            });
                        },
                          child : Icon(Icons.add),


                        ),
                        SizedBox.square(dimension:20 ),
                        ElevatedButton (onPressed:(){
    var no1 = int.parse(input1.text.toString());
    var no2 = int.parse(input2.text.toString());
    var minus = no1 - no2;

    result ="The subtraction of $no1 and $no2 is $minus" ;
    setState(() {

    });
  },
                          child : FaIcon(FontAwesomeIcons.minus),

                        ),
                          SizedBox.square(dimension:20 ),
                        ElevatedButton(onPressed:(){
                        },
                          child : FaIcon(FontAwesomeIcons.xmark),

                        ),
                          SizedBox.square(dimension:20 ),
                        ElevatedButton(onPressed:(){
                        },
                          child : FaIcon(FontAwesomeIcons.divide),

                        ),
                      ],
                      ),
SizedBox.square(dimension: 50),
Text("Result : $result", style: TextStyle(fontSize: 20),),
                  ],
        ),
      ),
















                               //INCREMENT COUNTER
    // Center(
    //
    //   child: Column(
    //     mainAxisAlignment: MainAxisAlignment.center,
    //     children: [
    //       Text("Count : $count", style: TextStyle(fontSize: 30)),
    //       ElevatedButton(onPressed:(){
    //   count++;
    //   setState(() {
    //
    //   });
    //       } ,
    //       child: Text("Increment counter", style: TextStyle(fontSize: 30)),
    //
    //       )
    //     ],
    //   ),
    // )

  );

  }
}



