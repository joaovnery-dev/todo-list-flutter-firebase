import 'package:flutter/material.dart';
import 'package:primeiro/firebase/auth_service.dart';
import 'package:primeiro/interfacePrimaria/botoes.dart';
import 'package:primeiro/interfacePrimaria/cadastro.dart';
import 'package:primeiro/interfacePrimaria/campo_texto.dart';
import 'package:primeiro/interfacePrimaria/home/home.dart';



class Entrada extends StatefulWidget {

  const Entrada({super.key});


  @override
  State<Entrada> createState() => _EntradaState();

}





class _EntradaState extends State<Entrada> {


  final AuthService auth =
      AuthService();



  final TextEditingController email =
      TextEditingController();



  final TextEditingController senha =
      TextEditingController();



  String? mensagem;







  @override
  void dispose() {


    email.dispose();


    senha.dispose();


    super.dispose();


  }









  Future<void> entrar() async {


    final erro =
        await auth.login(


      email:
          email.text.trim(),



      password:
          senha.text.trim(),



    );






    if(!mounted) return;






    if(erro == null){



      Navigator.pushReplacement(



        context,



        MaterialPageRoute(



          builder:
              (context)=>
                  const Home(),



        ),



      );



    }else{



      setState(() {


        mensagem = erro;


      });



    }



  }









  @override
  Widget build(BuildContext context) {



    return Scaffold(



      backgroundColor:
          const Color.fromARGB(
              255,
              204,
              195,
              195),




      body: Center(



        child: Container(



          width:
              600,



          height:
              700,



          padding:
              const EdgeInsets.all(20),





          decoration:
              BoxDecoration(



            color:
                const Color.fromARGB(
                    255,
                    7,
                    8,
                    8),



            borderRadius:
                BorderRadius.circular(20),



          ),







          child: Column(



            children: [





              const Icon(



                Icons.flutter_dash,

                size:
                    100,


                color:
                    Colors.white,


              ),







              const Text(



                "Entrada",



                style:
                    TextStyle(



                  color:
                      Colors.white,



                  fontSize:
                      25,



                  fontWeight:
                      FontWeight.bold,


                ),



              ),





              const SizedBox(
                height: 80,
              ),







              Campodetexto(



                controlador:
                    email,



                text:
                    "Email",



                password:
                    false,



              ),





              const SizedBox(
                height: 30,
              ),







              Campodetexto(



                controlador:
                    senha,



                text:
                    "Senha",



                password:
                    true,



              ),






              const SizedBox(
                height: 50,
              ),







              Botoes(



                text:
                    "Entrar",



                font:
                    30,



                pressed:
                    entrar,



              ),






              const SizedBox(
                height: 20,
              ),







              if(mensagem != null)



                Text(



                  mensagem!,



                  style:
                      const TextStyle(



                    color:
                        Colors.red,



                    fontSize:
                        18,


                  ),



                ),







              const SizedBox(
                height: 20,
              ),







              const Text(



                "Não tem uma conta? Crie uma",



                style:
                    TextStyle(



                  color:
                      Colors.white,



                  fontSize:
                      20,


                ),



              ),







              const SizedBox(
                height: 10,
              ),






              Botoes(



                text:
                    "Criar conta",



                font:
                    18,



                pressed:
                    (){



                  Navigator.push(



                    context,



                    MaterialPageRoute(



                      builder:
                          (context)=>
                              const Cadastro(),



                    ),



                  );



                },



              ),





            ],



          ),



        ),



      ),



    );



  }



}