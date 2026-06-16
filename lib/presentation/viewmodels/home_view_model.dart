import 'package:flutter/foundation.dart';

import '../../data/models/item_model.dart';
import '../../data/repositories/item_repository.dart';

/// Estados possíveis do carregamento de itens.
enum ItemViewState { idle, loading, loaded, error }

/// ViewModel para a [HomeScreen].
/// Contém toda a lógica de apresentação e estado — NUNCA lógica de UI.
/// Estende [ChangeNotifier] para integração com o pacote Provider.
class HomeViewModel extends ChangeNotifier {
  final ItemRepository _repository;

  HomeViewModel({ItemRepository? repository})
      : _repository = repository ?? ItemRepository();

  // ── Estado ────────────────────────────────────────────────────────────────

  ItemViewState _state = ItemViewState.idle;
  List<ItemModel> _items = [];
  String _errorMessage = '';

  // ── Getters públicos (somente-leitura para a View) ──────────────────────

  ItemViewState get state => _state;
  List<ItemModel> get items => List.unmodifiable(_items);
  String get errorMessage => _errorMessage;
  bool get isLoading => _state == ItemViewState.loading;

  // ── Métodos de ação ───────────────────────────────────────────────────────

  /// Carrega os itens do repositório e notifica os ouvintes.
  Future<void> loadItems() async {
    _setState(ItemViewState.loading);

    try {
      _items = await _repository.getItems();
      _setState(ItemViewState.loaded);
    } catch (e) {
      _errorMessage = 'Erro ao carregar itens: $e';
      _setState(ItemViewState.error);
    }
  }

  // ── Helpers privados ──────────────────────────────────────────────────────

  void _setState(ItemViewState newState) {
    _state = newState;
    notifyListeners();
  }
}
