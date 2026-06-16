import '../models/item_model.dart';

/// Serviço de dados brutos para [ItemModel].
/// Responsável por se comunicar com APIs externas ou banco de dados local.
/// Não contém lógica de negócio — apenas operações de I/O.
class ItemService {
  /// Simula uma busca remota de itens.
  /// Substitua pela chamada real ao ApiClient quando disponível.
  Future<List<ItemModel>> fetchItems() async {
    // Simula latência de rede
    await Future.delayed(const Duration(milliseconds: 500));

    return [
      const ItemModel(id: 1, titulo: 'Item Exemplo 1', descricao: 'Descrição do primeiro item.'),
      const ItemModel(id: 2, titulo: 'Item Exemplo 2', descricao: 'Descrição do segundo item.'),
    ];
  }
}
