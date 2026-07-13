import 'package:flutter/material.dart';
import 'package:primeiro/interfacePrimaria/botoes.dart';
import 'package:primeiro/interfacePrimaria/campo_texto.dart';
import 'package:primeiro/interfacePrimaria/home/tarefa.dart';



class Criadortarefa extends StatefulWidget {

  const Criadortarefa({super.key});


  @override
  State<Criadortarefa> createState() => _CriadortarefaState();

}




class _CriadortarefaState extends State<Criadortarefa> {



  final TextEditingController nome =
      TextEditingController();



  final TextEditingController descricao =
      TextEditingController();



  String erro = '';





  @override
  void dispose() {

    nome.dispose();

    descricao.dispose();

    super.dispose();

  }







  void criar(){



    if(nome.text.trim().isEmpty ||
       descricao.text.trim().isEmpty){


      setState(() {

        erro = "Preencha todos os campos";

      });


      return;

    }





    final tarefa = Tarefa(


      nome: nome.text.trim(),


      descricao: descricao.text.trim(),


    );






    Navigator.pop(

      context,

      tarefa,

    );


  }









  @override
  Widget build(BuildContext context) {


    return Scaffold(



      backgroundColor:
          Colors.grey[900],





      body: Center(



        child: Container(



          width: 600,

          height: 500,



          padding:
              const EdgeInsets.all(20),




          decoration: BoxDecoration(


            color: Colors.white,


            borderRadius:
                BorderRadius.circular(20),


          ),





          child: Column(



            children: [





              Align(


                alignment:
                    Alignment.topLeft,


                child: IconButton(


                  onPressed: (){


                    Navigator.pop(context);


                  },


                  icon:
                      const Icon(Icons.arrow_back),


                ),


              ),





              const Text(


                "Criar tarefa",



                style: TextStyle(


                  fontSize: 30,


                  fontWeight:
                      FontWeight.bold,


                ),


              ),






              const SizedBox(
                height: 30,
              ),






              Campodetexto(


                controlador: nome,


                text:
                    "Nome da tarefa",


                password:
                    false,


              ),





              const SizedBox(
                height: 20,
              ),






              Campodetexto(


                controlador: descricao,


                text:
                    "Descrição",


                password:
                    false,


              ),






              const SizedBox(
                height: 30,
              ),





              Botoes(


                text:
                    "Criar",


                font:
                    20,


                pressed:
                    criar,


              ),






              const SizedBox(
                height: 20,
              ),






              if(erro.isNotEmpty)



                Text(


                  erro,


                  style:
                      const TextStyle(


                    color:
                        Colors.red,


                    fontSize:
                        18,


                  ),


                ),





            ],



          ),



        ),


      ),



    );

  }


}