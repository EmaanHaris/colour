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
              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Container(
                    height: 45,
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                      boxShadow: [BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                        offset: Offset(0, 2),
                      )]
                    ),
                      child: DropdownButton(
                        isExpanded: true,
                              underline: SizedBox(),
                              focusColor: Colors.grey,
                              borderRadius: BorderRadius.circular(12),
                              elevation: 4,
                              value: dropDownValue,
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
                              icon: Icon(Icons.keyboard_arrow_down, color: Colors.blueGrey,size: 30,),
                            ),
                  ),
                ),
                SizedBox(width: 10,),
                Expanded(
                  child: ElevatedButton.icon(onPressed: (){
                    selectedColor=Colors.white;
                    //print("white color selected");
                  }, 
                  label: Text('ERASE',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 14,),),
                  icon: Icon(Icons.delete,size:19),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFCECEC),
                    foregroundColor: Color(0xFFD9534F),
                    elevation: 0,
                    padding: EdgeInsets.symmetric(horizontal: 16,vertical: 12,),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  
                  )
                  ),
                ),  

                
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
