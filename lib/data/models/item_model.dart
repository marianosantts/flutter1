/// Model de exemplo: representa um Item da aplicação.
/// Camada de dados — sem lógica de UI.
class ItemModel {
  final int id;
  final String titulo;
  final String descricao;

  const ItemModel({
    required this.id,
    required this.titulo,
    required this.descricao,
  });

  /// Constrói um [ItemModel] a partir de um mapa JSON.
  factory ItemModel.fromJson(Map<String, dynamic> json) {
    return ItemModel(
      id: json['id'] as int,
      titulo: json['titulo'] as String,
      descricao: json['descricao'] as String,
    );
  }

  /// Converte o modelo para um mapa JSON.
  Map<String, dynamic> toJson() => {
        'id': id,
        'titulo': titulo,
        'descricao': descricao,
      };

  @override
  String toString() => 'ItemModel(id: $id, titulo: $titulo)';
}
