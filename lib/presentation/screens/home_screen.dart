import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/home_view_model.dart';

/// Tela principal da aplicação.
/// Responsabilidade exclusiva: construir a árvore de Widgets e reagir ao estado
/// exposto pelo [HomeViewModel]. Nenhuma lógica de negócio aqui.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Dispara o carregamento de dados assim que a tela é montada,
    // sem causar setState durante o build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeViewModel>().loadItems();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('MVVM — Home'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _buildBody(viewModel),
    );
  }

  Widget _buildBody(HomeViewModel viewModel) {
    switch (viewModel.state) {
      case ItemViewState.loading:
        return const Center(child: CircularProgressIndicator());

      case ItemViewState.error:
        return Center(
          child: Text(
            viewModel.errorMessage,
            style: const TextStyle(color: Colors.red),
            textAlign: TextAlign.center,
          ),
        );

      case ItemViewState.loaded:
        if (viewModel.items.isEmpty) {
          return const Center(child: Text('Nenhum item encontrado.'));
        }
        return ListView.builder(
          itemCount: viewModel.items.length,
          itemBuilder: (context, index) {
            final item = viewModel.items[index];
            return ListTile(
              leading: CircleAvatar(child: Text('${item.id}')),
              title: Text(item.titulo),
              subtitle: Text(item.descricao),
            );
          },
        );

      case ItemViewState.idle:
        return const SizedBox.shrink();
    }
  }
}
