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


class Homepg extends StatelessWidget {
  var passtext = TextEditingController();
  var email = TextEditingController();
  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar: AppBar(
          title: Text("HomePage"),
        ),
        body:
        // CARD WIDGET
// Center(child: Card(
//     elevation: 6,
//     shadowColor: Colors.grey,
//     child:Text("Curasoul" ,style: TextStyle(fontSize: 40))))


Center(child: Container(
  width: 230,
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      TextField(
controller: email,
        keyboardType: TextInputType.phone,
        decoration: InputDecoration(
      hintText: "Enter email",
          suffixIcon: Icon(Icons.add),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(
              color: Colors.yellowAccent,

            )
          ),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(
              color: Colors.lightBlueAccent,
            )
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
          )

        ),

      ),
      Container(
        height: 20,
      ),
      TextField(
        controller: passtext ,
        obscureText: true,
        decoration: InputDecoration(

hintText: "Enter password",
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(
                  color: Colors.lightBlueAccent,
                )
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
            )
        ),

      ),
      ElevatedButton(onPressed: (){
        String uemail = email.text.toString();
        String upass = passtext.text.toString();
        print("userEmail is : $uemail and pass is : $upass");
      } ,
        child: Text("Login"),

      )
    ],
  ),
)),


    );

  }
}
