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
    var arrColors = [Colors.red ,Colors.orange , Colors.yellow, Colors.indigo, Colors.blue, Colors.green   ];
    return Scaffold(
      appBar: AppBar(
        title: Text("HomePage"),
      ),
      //Date time Format
      body:
GridView.builder(itemBuilder: (context , index){
  return Container(color: arrColors[index],);

},
itemCount: arrColors.length, gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10),
)



















        
// GRIDVIEW COUNT
//     GridView.count(crossAxisCount: 4,
//       mainAxisSpacing: 10,
//       crossAxisSpacing: 10,
//       children: [
//         Container(
//
//           color: Colors.green,
//         ),
//         Container(
//           color: Colors.blue,
//         ),
//         Container(
//           color: Colors.purple,
//         ),
//         Container(
//           color: Colors.black,
//         ),
//         Container(
//           color: Colors.yellowAccent,
//         ),
//         Container(
//           color: Colors.orangeAccent,
//         ),
//         Container(
//           color: Colors.grey,
//         ),
//
//       ],
//     ),




//GRIDVIEW EXTENT
//     GridView.extent(maxCrossAxisExtent: 200 ,
//       mainAxisSpacing: 10,
//       crossAxisSpacing: 10,
// children: [
//   Container(
//
//     color: Colors.green,
//   ),
//   Container(
//     color: Colors.blue,
//   ),
//   Container(
//     color: Colors.purple,
//   ),
//   Container(
//     color: Colors.black,
//   ),
//   Container(
//     color: Colors.yellowAccent,
//   ),
//   Container(
//     color: Colors.orangeAccent,
//   ),
//   Container(
//     color: Colors.grey,
//   ),
// ],
//     ),

    );
  }
}
