import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RoundedBtn extends StatelessWidget {
  final String btn_name;
  final Icon? icon;
  final Color? bgcolor;
  final TextStyle? textStyle;
  final VoidCallback? callback;

  RoundedBtn({this.textStyle , this.bgcolor = Colors
      .blue, required this.btn_name, this.icon, this.callback});


  @override
  Widget build(BuildContext context) {
    return ElevatedButton(

      onPressed: () {
        callback!();
      },

      child: icon != null ? Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon!,
          Container(
          width: 10,
          ),
          Text(btn_name, style: textStyle?? const TextStyle(fontSize: 18 )),
        ],
      ) :

      Text(btn_name, style: textStyle),
      style: ElevatedButton.styleFrom(

        backgroundColor: bgcolor,
shadowColor: bgcolor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(30)),

      ),
      ),
    );

  }
}