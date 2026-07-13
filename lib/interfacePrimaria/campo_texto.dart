import 'package:flutter/material.dart';

class Campodetexto extends StatelessWidget{
  final TextEditingController controlador;
  final String text;
  final bool password;


const Campodetexto({super.key,required this.controlador,required this.text,required this.password});

@override
  Widget build(BuildContext context) {

    return TextField(
       decoration: InputDecoration(filled: true,fillColor: Colors.white,hintText: text,hintStyle: TextStyle(color: Colors.grey),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(color: Colors.blue),
              )),
              style: const TextStyle(color: Colors.black),
              controller: controlador,
              obscureText: password,
    );
  }




  
}