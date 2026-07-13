import 'package:flutter/material.dart';


class Botoes extends StatelessWidget{
final String text;
final VoidCallback pressed;
final double font;
const Botoes({required this.text,required this.pressed,required this.font});

@override
  Widget build(BuildContext context) {
    
    return ElevatedButton(style: ElevatedButton.styleFrom(fixedSize: const Size(180,50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)
                )),onPressed: pressed,child: Text(text,style: TextStyle(fontSize: font,color: Colors.black)),);
  }



  
}
