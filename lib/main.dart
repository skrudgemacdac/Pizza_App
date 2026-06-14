import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:pizza_repository/pizza_repository.dart';

import 'Screens/home/blocs/get_pizza_bloc.dart';
import 'Screens/home/views/home_screen.dart';
import 'blocs/cart/cart_bloc.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();   // ← Обязательно
  await Firebase.initializeApp();              // ← Инициализация Firebase

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<PizzaRepo>(
          create: (context) => FirebasePizzaRepo(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<GetPizzaBloc>(
            create: (context) => GetPizzaBloc(
              context.read<PizzaRepo>(),
            )..add(GetPizza()),
          ),
          BlocProvider<CartBloc>(
            create: (context) => CartBloc(),
          ),
        ],
        child: MaterialApp(
          title: 'PIZZA',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
            useMaterial3: true,
          ),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}

