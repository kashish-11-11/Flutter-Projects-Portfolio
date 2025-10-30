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
  RangeValues values =  RangeValues(1, 10);


  @override
  Widget build(BuildContext context) {
    RangeLabels labels = RangeLabels(values.start.toString(), values.end.toString());
    return Scaffold(
      appBar:  AppBar(
        title: Text("Range slider"),
      ),
      body:
        RangeSlider(
          values: values,
            min: 1,
            activeColor: Colors.purpleAccent,
            inactiveColor: Colors.purpleAccent.shade400,
            max: 10,
            divisions : 10,
            labels: labels,
            onChanged: (newValue){
values = newValue;


print("${newValue.start}, ${newValue.end}");
setState(() {

});
            }),

    );

  }
}



