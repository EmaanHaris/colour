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
  
  //Color red=Colors.red;
  Color? dropDownValue;
  Color? squareColor;
  Color? circleColor;
  Color? starColor;
  Color? eraserColor=Colors.white;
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
                     icon: Icon(Icons.arrow_drop_down),),
                ),
                ElevatedButton.icon(onPressed: (){
                  //eraserColor=Colors.white;
                  selectedColor=eraserColor;
                  //print("white color selected");
                }, label: Text('ERASE',style: TextStyle(),),icon: Icon(Icons.delete),),
                
              ]
            ),
            SizedBox(height: 30,),
            GestureDetector(
              onTap: () {
                setState(() {
                  //containerColor=dropDownValue;
                  selectedColor==Colors.white?squareColor=selectedColor:squareColor=selectedColor;
                });
              },
              child: Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  color: squareColor,
                  border: Border.all(color: Colors.black,width: 6)
                ),
              ),
            ),
            SizedBox(height: 18,),
            GestureDetector(
              onTap: () {
                setState(() {
                  //containerColor=dropDownValue;
                  selectedColor==Colors.white?circleColor=selectedColor:circleColor=selectedColor;
                });
              },
              child: Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  color: circleColor,
                   shape: BoxShape.circle,
                  border: Border.all(color: Colors.black,width: 6)
                ),
              ),
            ),
            SizedBox(height: 18,),
            GestureDetector(
              onTap: () {
                setState(() {
                  //containerColor=dropDownValue;
                  selectedColor==Colors.white?starColor=selectedColor:starColor=selectedColor;
                });
              },
              child: Container(
                width: 200,
                height: 200,
                decoration: ShapeDecoration(
                  color: starColor,
                  shape: StarBorder(points: 5, innerRadiusRatio: 0.4,side: BorderSide(color: Colors.black,width: 6))
                ),
              ),
            )
          ],
        ),
      )),
    );
  }
}
