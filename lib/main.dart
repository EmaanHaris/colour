import 'package:colour/custom_widgets.dart/custom_container.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}


class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ColorIt(),
    );
  }
}

class ColorIt extends StatefulWidget {
  const new({super.key});

  @override
  State<ColorIt> createState() => _ColorItState();
}

class _ColorItState extends State<ColorIt> {
  List<Color> colors=[Colors.red,Colors.yellow,Colors.orange,Colors.green,Colors.lightBlue];
  //[square's color,circle's color,star's color];
  List<Color?> shapeColor = [null, null, null];
  Color? dropDownValue;
  Color? selectedColor;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Color",style: TextStyle(fontSize: 30,color: Colors.white,fontWeight: FontWeight.bold),),backgroundColor: Colors.blue, centerTitle: true,),
      backgroundColor: Colors.white,
      body: SafeArea(child:
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue),
                  ),
                    child: DropdownButton(
                            focusColor: Colors.grey,
                            //dropdownColor: Colors.,
                            borderRadius: BorderRadius.circular(12),
                            elevation: 5,
                            value: dropDownValue,
                            //style: TextStyle(color: Colors.black),
                            items:  [DropdownMenuItem<Color>(child:Text('Red'),value: colors[0], ),
                                    DropdownMenuItem<Color>(child:Text('Yellow'),value: colors[1], ),
                                    DropdownMenuItem<Color>(child:Text('Orange'),value: colors[2], ),
                                    DropdownMenuItem<Color>(child:Text('Green'),value: colors[3], ),
                                    DropdownMenuItem<Color>(child:Text('Blue'),value: colors[4]) 
                                    ],
                            onChanged: (Color? value) {
                                          setState(() {
                                            dropDownValue=value;
                                            selectedColor=value;
                                          });
                                        },
                            icon: Icon(Icons.arrow_drop_down),
                          ),
                ),
                ElevatedButton.icon(onPressed: (){
                  selectedColor=Colors.white;
                  //print("white color selected");
                }, label: Text('ERASE',style: TextStyle(),),icon: Icon(Icons.delete),),
                
              ]
            ),
            SizedBox(height: 30,),
            GestureDetector(
              onTap: () {
                setState(() {
                  //containerColor=dropDownValue;
                  selectedColor==Colors.white?shapeColor[0]=selectedColor!:shapeColor[0]=selectedColor!;
                });
              },
              child: CustomContainer(height: 200, width: 200,decoration: BoxDecoration(color: shapeColor[0],
                                                                                        border: Border.all(color: Colors.black,width: 6)
                                                                                      ),),
            ),
            SizedBox(height: 18,),
            GestureDetector(
              onTap: () {
                setState(() {
                  //containerColor=dropDownValue;
                  selectedColor==Colors.white?shapeColor[1]=selectedColor:shapeColor[1]=selectedColor;
                });
              },
              child: CustomContainer(height: 200, width: 200,decoration: BoxDecoration(color: shapeColor[1],
                                                                                        shape:BoxShape.circle ,
                                                                                        border: Border.all(color: Colors.black,width: 6)
                                                                                      ),),
            ),
            SizedBox(height: 18,),
            GestureDetector(
              onTap: () {
                setState(() {
                  //containerColor=dropDownValue;
                  selectedColor==Colors.white?shapeColor[2]=selectedColor:shapeColor[2]=selectedColor;
                });
              },
              child: CustomContainer(height: 200, width: 200, decoration:ShapeDecoration(color: shapeColor[2],
                                                                                          shape: StarBorder(points: 5, innerRadiusRatio: 0.4,side: BorderSide(color: Colors.black,width: 6))
                                                                                        ), )
            )
          ],
        ),
      )),
    );
  }
}
