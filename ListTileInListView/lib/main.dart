import 'package:flutter/material.dart';

void main (){
  runApp(FlutterApp());
}
class FlutterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "flutterApp",
      debugShowCheckedModeBanner: false ,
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
var arrNames = ["Kashish" , "Ramesh" , "Rahul","Jay"];

    return Scaffold(
        appBar: AppBar(
          title: Text("Homepage"),

        ),

        body:
ListView.separated(itemBuilder: (context , index){
          return ListTile(
            leading: Text('${index + 1}'),
            title: Text(arrNames[index]),
            subtitle: Text("Number"),
            trailing:Icon(Icons.add) ,

          );
    },
    itemCount: arrNames.length,
separatorBuilder: (context , index){
  return Divider(height: 20,thickness: 4,);
},
)

    );



}
}

