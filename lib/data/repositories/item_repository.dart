import '../models/item_model.dart';
import '../services/item_service.dart';

/// Repositório de [ItemModel].
/// Atua como única fonte da verdade (Single Source of Truth) para a camada
/// de apresentação. Abstrai a origem dos dados (API, cache, banco local).
class ItemRepository {
  final ItemService _service;

  ItemRepository({ItemService? service}) : _service = service ?? ItemService();

  /// Retorna a lista de itens disponíveis.
  Future<List<ItemModel>> getItems() async {
    // Aqui você pode adicionar lógica de cache, transformação ou tratamento
    // de erros antes de entregar os dados ao ViewModel.
    return _service.fetchItems();
  }
}
