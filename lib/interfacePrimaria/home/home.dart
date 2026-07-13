import 'package:flutter/material.dart';
import 'package:primeiro/firestore_service.dart';
import 'package:primeiro/interfacePrimaria/home/criadorTarefa.dart';
import 'package:primeiro/interfacePrimaria/home/tarefa.dart';



class Home extends StatefulWidget {

  const Home({super.key});


  @override
  State<Home> createState() => _HomeState();

}




class _HomeState extends State<Home> {


  final FirestoreService firestore =
      FirestoreService();





  @override
  Widget build(BuildContext context) {


    return Scaffold(


      backgroundColor:
          Colors.grey[900],




      appBar: AppBar(


        title:
            const Text(
              "Lista de Tarefas",
            ),


      ),







      body: Padding(


        padding:
            const EdgeInsets.all(16),



        child: Column(



          children: [






            const Text(


              "👋 Bem-vindo!",



              style: TextStyle(


                color:
                    Colors.white,


                fontSize:
                    32,


                fontWeight:
                    FontWeight.bold,


              ),


            ),





            const SizedBox(
              height: 10,
            ),






            const Text(


              "Organize seu dia.",



              style: TextStyle(


                color:
                    Colors.white,


                fontSize:
                    22,


              ),


            ),






            const SizedBox(
              height: 30,
            ),






            Expanded(



              child: StreamBuilder<List<Tarefa>>(



                stream:
                    firestore.tarefasStream(),





                builder:
                    (context, snapshot) {




                  if(snapshot.connectionState ==
                      ConnectionState.waiting){



                    return const Center(



                      child:
                          CircularProgressIndicator(),



                    );


                  }







                  if(snapshot.hasError){



                    return Center(



                      child: Text(


                        "Erro: ${snapshot.error}",


                        style:
                            const TextStyle(


                          color:
                              Colors.red,


                        ),


                      ),



                    );


                  }







                  final tarefas =
                      snapshot.data ?? [];









                  if(tarefas.isEmpty){



                    return const Center(



                      child: Text(


                        "Nenhuma tarefa cadastrada",


                        style:
                            TextStyle(


                          color:
                              Colors.white,


                          fontSize:
                              20,


                        ),


                      ),



                    );


                  }








                  return ListView.builder(



                    itemCount:
                        tarefas.length,





                    itemBuilder:
                        (context,index){



                      final tarefa =
                          tarefas[index];






                      return Card(



                        color:
                            tarefa.concluida

                            ? Colors.green[200]

                            : Colors.white,





                        child: ListTile(



                          title:
                              Text(


                            tarefa.nome,


                            style:
                                const TextStyle(


                              fontWeight:
                                  FontWeight.bold,


                            ),


                          ),





                          subtitle:
                              Text(

                            tarefa.descricao,

                          ),







                          leading:
                              Checkbox(



                            value:
                                tarefa.concluida,





                            onChanged:
                                (valor) async {



                              final nova =
                                  tarefa.copyWith(


                                concluida:
                                    valor ?? false,


                              );





                              await firestore
                                  .atualizarTarefa(
                                    nova,
                                  );



                            },



                          ),







                          trailing:
                              IconButton(



                            icon:
                                const Icon(


                              Icons.delete,


                              color:
                                  Colors.red,


                            ),





                            onPressed:
                                () async {



                              await firestore
                                  .removerTarefa(
                                    tarefa.id,
                                  );



                            },


                          ),





                        ),


                      );




                    },



                  );




                },



              ),


            ),






          ],


        ),



      ),







      floatingActionButton:
          FloatingActionButton(



        backgroundColor:
            Colors.blue,



        child:
            const Icon(
              Icons.add,
            ),






        onPressed:
            () async {



          final tarefa =
              await Navigator.push<Tarefa>(



            context,



            MaterialPageRoute(



              builder:
                  (context) =>
                      const Criadortarefa(),



            ),



          );








          if(tarefa != null){



            await firestore
                .adicionarTarefa(
                  tarefa,
                );



          }



        },



      ),



    );


  }



}