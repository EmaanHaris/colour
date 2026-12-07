import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  final double width;
  final double height;
  final Color? color;
  final Decoration decoration;


  const new({super.key,required this.height,required this.width,this.color,required this.decoration});


  @override
  Widget build(BuildContext context) {
    return Container(
      height:height ,
      width: width,
      decoration: decoration
    );
  }
}

