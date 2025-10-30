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
var weight = TextEditingController();

var heightInches = TextEditingController();

var heightFeet = TextEditingController();

var result = "";

var stage = "";
var bgcolor = Colors.white;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        title: Text("BMI App"),
      ),
      body:
Container(
color: bgcolor,
  child: Column(

    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Center(
        child: Container(
          height: 50,
          width: 200,
          child: TextField(
            controller: weight,

            keyboardType: TextInputType.text,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.tealAccent,
              hintText: "Enter ur weight in kgs",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(30)),
        )
            ),
          ),
        ),
      ),
      SizedBox.square(
        dimension: 20,
      ),
      Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 50,
              width: 200,
              child: TextField(
                controller: heightFeet,

                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.tealAccent,
                    hintText: "Enter ur height in feet",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(30)),
                    )
                ),
              ),
            ),
        SizedBox.square(dimension: 5),
        Container(
              height: 50,
              width: 200,
              child: TextField(
                controller: heightInches,

                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.tealAccent,
                    hintText: "Height in inches",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(30)),
                    )
                ),
              ),
            ),
          ],
        ),
      ),
      SizedBox.square(dimension: 40,),
      ElevatedButton(
        style: ElevatedButton.styleFrom(
        elevation: 7,
          shadowColor: Colors.greenAccent
        ),
        onPressed:(){
  var wt = weight.text.toString();
  var ht_feet = heightFeet.text.toString();
  var ht_inches = heightInches.text.toString();
  if(wt!= ""&& ht_feet != "" && ht_inches != ""){
   var iwt = int.parse(wt);
   var iht_inches = int.parse((ht_inches));
   var iht_feet = int.parse((ht_feet));
   var htInCMs = (iht_feet * 0.3048) + (iht_inches * 0.0254);
   var bmi = iwt / (htInCMs* htInCMs);

   setState(() {
     result =  bmi.toString();
  if(bmi <= 18.5){
   setState(() {
     stage = "Underweight";
     bgcolor = Colors.redAccent;
   });

    }
  else if(bmi >= 18.5 && bmi <= 24.9 ){
    setState(() {
      stage = "Normal wt, Congrats";
      bgcolor = Colors.green;
    });

  }
  else if(bmi >=25 && bmi <= 29.9){
    setState(() {
      bgcolor = Color(0xD97676FF);
      stage = "Overweight";
    });


  }
  else
    {
     setState(() {
       bgcolor = Colors.redAccent;
       stage = "Obese, need to take care of urself";

     });

    }
   });

  }
  else{
    setState(() {
      result = "Please input all fields!!!"
      ;
    });

  }



      },
          child: Text("Calculate", style: TextStyle(fontSize: 20),),
      ),

      SizedBox.square(dimension: 20,),
      Text("Your BMI :", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400)),
      Text(result, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),

    Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
            "$stage ", style: TextStyle(fontSize: 18)
        ),
      Container(child: FaIcon(FontAwesomeIcons.faceSmile, size: 30, color: Colors.greenAccent,)),
        Text(" !!!", style: TextStyle(fontSize: 18)),
      ],
    ),


    ],
  ),
)

    );

  }
}



