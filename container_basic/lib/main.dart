import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false ,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {

      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text('containerbasics'),
      ),
      body:
        SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(right: 10),
                        height: 200,
                      width: 200,
                        color: Colors.amberAccent,

                      ),
                      Container(
                        margin: EdgeInsets.only(right: 10),
                        height: 200,
                  width: 200,
                        color: Colors.orangeAccent,

                      ),
                      Container(
                        margin: EdgeInsets.only(right: 10),
                        height: 200,
                  width: 200,
                        color: Colors.purpleAccent,

                      ),

                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(bottom: 10, top: 10),

                  height: 200,

                  color: Colors.red,

                ),
                Container(
                  margin: EdgeInsets.only(bottom: 10),
                  height: 200,

                  color: Colors.purple,

                ),
                Container(
                  margin: EdgeInsets.only(bottom: 10),
                  height: 200,

                  color: Colors.orangeAccent,

                ),
                Container(
                  margin: EdgeInsets.only(bottom: 10),
                  height: 200,

                  color: Colors.indigoAccent,

                ),
              ],
            ),
          ),
        )


     // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
