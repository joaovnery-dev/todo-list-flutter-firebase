import 'dart:async';

import 'package:flutter/material.dart';
import 'package:primeiro/firebase/auth_service.dart';
import 'package:primeiro/interfacePrimaria/botoes.dart';
import 'package:primeiro/interfacePrimaria/campo_texto.dart';



class Cadastro extends StatefulWidget{
const Cadastro({super.key});

@override
State <Cadastro>  createState() => CadastroState();

}


class CadastroState extends State<Cadastro>{
String? mensagem;
  AuthService criacao = AuthService();
final _email = TextEditingController();
final _controladorDeSenha = TextEditingController();
final TextEditingController _senha = TextEditingController();
@override
void dispose() {
  _email.dispose();
  _controladorDeSenha.dispose();
  _senha.dispose();
  super.dispose();
}
@override
Widget build(BuildContext context){
  return Scaffold(
      backgroundColor: const Color.fromARGB(255, 204, 195, 195),
     body: Center(
      child: Container(
        padding: const EdgeInsets.all(20),
        height: 600,
        width: 700,
        decoration: 
        BoxDecoration(
          color: Color.fromARGB(255, 7, 8, 8),
          borderRadius: BorderRadius.circular(20)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            
            Align(
              alignment: AlignmentGeometry.topLeft,
              child: IconButton(onPressed: (){
                Navigator.pop(context);
              }, icon: Icon(Icons.logout,color: Colors.white,size: 40,)),
            ),
            

            const Icon(Icons.flutter_dash,size: 100,color: Colors.white,),
             const Text('Cadastro',style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255),fontSize: 20,fontWeight: FontWeight.bold),),
            
            const SizedBox(height: 20,),
            ////////////////////cadastro///////////////////
            ///email
            Campodetexto(controlador: _email, text: "Email",password: false,),



              const SizedBox(height: 50,),
            /////senha
            ///
              Campodetexto(controlador: _senha, text: "Senha", password: true),

              SizedBox(height: 20,),

              Campodetexto(controlador: _controladorDeSenha, text: "confirme sua senha", password: true),


           const SizedBox(height: 30,),


           Botoes(text: "Criar", pressed: ()async{
            
          
            if(_senha.text == _controladorDeSenha.text && _senha.text.isNotEmpty){
             String? erro = await criacao.criarConta(email: _email.text, password: _senha.text);
            if(erro == null){
              
              //criou conta 
              setState(() {
                mensagem = 'Conta criada com sucesso!';
              });
               Timer(Duration(seconds: 2),(){
              Navigator.pop(context);
              });
              }
            else{
              setState(() {
                mensagem = erro;
              });

            }
             
              
              
              
             
            }
            else{
              setState(() {
                mensagem = 'Senhas não conferem ou estão vazias';
              });
            }
           },font: 30,),


           if (mensagem != null)
              Text(
                mensagem!,
                style: TextStyle(
                  color: mensagem == "Conta criada com sucesso!"
                      ? Colors.green
                      : Colors.red,
                  fontSize: 30,
                ),
              ),









          ],
        ),
      ),
     ),
      
  );
}




}

