import 'package:customfont/ui_helper/util.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(FlutterApp());
}

class FlutterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "flutterApp",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
textTheme: TextTheme(
  headlineLarge: TextStyle(fontSize: 60, fontWeight: FontWeight.w500),
  headlineMedium: TextStyle(fontSize: 40, fontWeight: FontWeight.w400),
)
      ),
      home: Homepg(),
    );
  }
}

class Homepg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("HomePage"),
      ),
      body:
          Column(
            children: [
      Text("text 1", style: Theme.of(context).textTheme.headlineLarge!.copyWith(color: Colors.blue)),
      Text("text 2", style: Theme.of(context).textTheme.headlineMedium),
      Text("text 3", style: Theme.of(context).textTheme.headlineLarge),
      Text("text 4", style: mTextStyle30()),
          ]
      )
    );

  }
}
