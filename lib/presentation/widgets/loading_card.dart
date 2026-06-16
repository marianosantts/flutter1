import 'package:flutter/material.dart';

/// Widget reutilizável de exemplo: exibe um card de carregamento com shimmer visual.
/// Widgets na pasta /widgets NÃO acessam o ViewModel — recebem dados via parâmetros.
class LoadingCard extends StatelessWidget {
  const LoadingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: const ListTile(
        leading: CircularProgressIndicator(),
        title: Text('Carregando...'),
      ),
    );
  }
}
