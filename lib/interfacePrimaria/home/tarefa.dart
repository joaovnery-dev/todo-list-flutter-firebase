class Tarefa {

  final String id;
  final String nome;
  final String descricao;
  final bool concluida;


  Tarefa({
    this.id = '',
    required this.nome,
    required this.descricao,
    this.concluida = false,
  });



  factory Tarefa.fromMap(
    Map<String,dynamic> map,
    String id,
  ){

    return Tarefa(

      id: id,

      nome: map['nome'] ?? '',

      descricao: map['descricao'] ?? '',

      concluida: map['concluida'] ?? false,

    );

  }





  Map<String,dynamic> toMap(){

    return {

      "nome": nome,

      "descricao": descricao,

      "concluida": concluida,

      "criadaEm": DateTime.now(),

    };

  }




  Tarefa copyWith({

    bool? concluida,

  }){

    return Tarefa(

      id: id,

      nome: nome,

      descricao: descricao,

      concluida:
          concluida ?? this.concluida,

    );

  }

}