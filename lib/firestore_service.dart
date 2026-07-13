import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:primeiro/interfacePrimaria/home/tarefa.dart';



class FirestoreService {


  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;


  final FirebaseAuth _auth =
      FirebaseAuth.instance;





  String? get usuarioId {

    return _auth.currentUser?.uid;

  }





  CollectionReference<Map<String,dynamic>> _tarefasRef(){


    final id = usuarioId;


    if(id == null){

      throw Exception(
        "Usuário não está logado"
      );

    }



    return _firestore

        .collection("usuarios")

        .doc(id)

        .collection("tarefas");


  }







  // ADICIONAR TAREFA

  Future<void> adicionarTarefa(
      Tarefa tarefa
      ) async {


    await _tarefasRef().add({

      "nome": tarefa.nome,

      "descricao": tarefa.descricao,

      "concluida": false,

      "criadaEm": Timestamp.now(),


    });


  }








  // BUSCAR EM TEMPO REAL

  Stream<List<Tarefa>> tarefasStream(){


    return _tarefasRef()

        .orderBy(
          "criadaEm",
          descending: false,
        )


        .snapshots()



        .map((snapshot){



          return snapshot.docs.map((doc){


            return Tarefa.fromMap(

              doc.data(),

              doc.id,

            );


          }).toList();



        });


  }









  // ALTERAR CHECKBOX

  Future<void> atualizarTarefa(
      Tarefa tarefa
      ) async {



    await _tarefasRef()

        .doc(tarefa.id)

        .update({

          "concluida":
              tarefa.concluida,


        });


  }








  // EXCLUIR

  Future<void> removerTarefa(
      String id
      ) async {



    await _tarefasRef()

        .doc(id)

        .delete();


  }



}