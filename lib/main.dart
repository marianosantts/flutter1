import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/repositories/item_repository.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/viewmodels/home_view_model.dart';

void main() {
  runApp(const MyApp());
}

/// Ponto de entrada da aplicação.
/// O [MultiProvider] injeta todos os ViewModels globais na árvore de Widgets,
/// garantindo que as Screens consumam o estado sem depender de lógica própria.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Adicione novos ViewModels aqui conforme o projeto crescer.
        ChangeNotifierProvider<HomeViewModel>(
          create: (_) => HomeViewModel(
            repository: ItemRepository(),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter MVVM App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
