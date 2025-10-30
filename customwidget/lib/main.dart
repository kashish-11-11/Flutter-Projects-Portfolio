import 'package:customwidget/widgets/rounded_btn_widget.dart';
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

Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Container(
        width: 170,
        height: 70,

        child: RoundedBtn(
            btn_name : "Login",
            icon : Icon(Icons.lock),
            callback: () { print("Login clicked!!!")   ;
            },
          bgcolor: Colors.lightBlueAccent,

        ),
      ),
      Container(
        height:20 ,
      ),
      Container(
        width: 170,
        height: 70,
        child: RoundedBtn(
          btn_name : "Login",
          icon : Icon(Icons.lock),
          callback: () { print("Login clicked!!!")   ;
          },
          bgcolor: Colors.lightBlueAccent,

        ),
      ),
    ],
  ),
),








        // Column(
        //   children: [topitems(),contacts(),  bottom(),bottomest(),
        //   ],
        // )


    );
  }
}




//SPLITTED CODE IN CLASSES

// class topitems extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//    return   Expanded(
//      flex : 2,
//      child: Container(
//
//        color: Colors.yellow,
//        child:  SingleChildScrollView(
//          scrollDirection: Axis.horizontal,
//          child: Row(
//            children: [
//              Container(
//
//                margin: EdgeInsets.all(10),
//                child: CircleAvatar(
//                  radius: 30,
//                  backgroundColor: Colors.grey,
//                ),
//              ),
//              Container(
//
//                margin: EdgeInsets.all(10),
//                child: CircleAvatar(
//                  radius: 30,
//                  backgroundColor: Colors.black,
//                ),
//              ),
//              Container(
//                margin: EdgeInsets.all(10),
//                child: CircleAvatar(
//                  radius: 30,
//                  backgroundColor: Colors.cyanAccent,
//                ),
//              ),
//              Container(
//                margin: EdgeInsets.all(10),
//                child: CircleAvatar(
//                  radius: 30,
//                  backgroundColor: Colors.red,
//                ),
//              ),
//              Container(
//                margin: EdgeInsets.all(10),
//                child: CircleAvatar(
//                  radius: 30,
//                  backgroundColor: Colors.grey,
//                ),
//              ),
//              Container(
//                margin: EdgeInsets.all(10),
//                child: CircleAvatar(
//                  radius: 30,
//                  backgroundColor: Colors.indigo,
//                ),
//              ),
//              Container(
//                margin: EdgeInsets.all(10),
//                child: CircleAvatar(
//                  radius: 30,
//                  backgroundColor: Colors.pink,
//                ),
//              ),
//              Container(
//                margin: EdgeInsets.all(10),
//                child: CircleAvatar(
//                  radius: 30,
//                  backgroundColor: Colors.orange,
//                ),
//              ),
//            ],
//          ),
//        ),
//      ),
//    );
//
//   }
// }
// class contacts extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//    return  Expanded(
//      flex: 5,
//      child: Container(
//        color: Colors.lightBlueAccent,
//        child:  ListView.separated(itemBuilder: (context , index){
//          return
//            ListTile(
//              leading: CircleAvatar(
//                backgroundColor: Colors.grey,
//              ),
//              title: Text("${arrPersonNames[index]}"),
//              subtitle: Text("Number"),
//              trailing: Icon(Icons.delete),
//
//            );
//
//        },
//          itemCount: arrPersonNames.length,
//          separatorBuilder: (context, index  ){
//            return Divider(height: 20,
//                thickness: 4);
//          },
//        ),
//      ),
//    );
//   }
// }
// class bottom extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//    return  Expanded(
//      flex: 2,
//      child: Container(
//        color: Colors.red,
//        child: SingleChildScrollView(
//          scrollDirection: Axis.horizontal,
//          child: Row(
//            children: [
//              Container(
//                decoration: BoxDecoration(
//                  color: Colors.lightGreenAccent,
//                  borderRadius: BorderRadius.all(Radius.circular(20)),
//                ),
//                margin: EdgeInsets.all(10),
//                width: 150,
//                height: 100,
//
//
//              ),
//              Container(
//                margin: EdgeInsets.all(10),
//                width: 150,
//                height: 100,
//                decoration: BoxDecoration(
//                  color: Colors.lightGreenAccent,
//                  borderRadius: BorderRadius.all(Radius.circular(20)),
//                ),
//              ),
//              Container(
//                margin: EdgeInsets.all(10),
//                width: 150,
//                height: 100,
//                decoration: BoxDecoration(
//                  color: Colors.lightGreenAccent,
//                  borderRadius: BorderRadius.all(Radius.circular(20)),
//                ),
//              ),
//              Container(
//                margin: EdgeInsets.all(10),
//                width: 150,
//                height: 100,
//                decoration: BoxDecoration(
//                  color: Colors.lightGreenAccent,
//                  borderRadius: BorderRadius.all(Radius.circular(20)),
//                ),
//              ),
//              Container(
//                margin: EdgeInsets.all(10),
//                width: 150,
//                height: 100,
//                decoration: BoxDecoration(
//                  color: Colors.lightGreenAccent,
//                  borderRadius: BorderRadius.all(Radius.circular(20)),
//                ),
//              ),
//            ],
//          ),
//        ),
//      ),
//    );
//   }
// }
// class bottomest extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     return  Expanded(
//       flex: 2,
//       child: Container(
//         color: Colors.blue,
//         child: SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: Row(
//             children: [
//               Container(
//                 margin: EdgeInsets.all(10),
//                 width: 70,
//                 height: 70,
//                 color: Colors.grey,
//               ),
//               Container(
//                 margin: EdgeInsets.all(10),
//                 width: 70,
//                 height: 70,
//                 color: Colors.grey,
//               ),
//               Container(
//                 margin: EdgeInsets.all(10),
//                 width: 70,
//                 height: 70,
//                 color: Colors.grey,
//               ),
//               Container(
//                 margin: EdgeInsets.all(10),
//                 width: 70,
//                 height: 70,
//                 color: Colors.grey,
//               ),
//               Container(
//                 margin: EdgeInsets.all(10),
//                 width: 70,
//                 height: 70,
//                 color: Colors.grey,
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   }
// }

