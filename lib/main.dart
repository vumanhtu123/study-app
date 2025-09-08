// main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_vn/presentation/home/cubit/home.cubit.dart';
import 'package:study_vn/presentation/home/home.screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CounterCubit()),
        // thêm các cubit/bloc khác ở đây
      ],
      child: MaterialApp(
        title: 'Flutter Base with Cubit',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const CounterScreen(),
      ),
    );
  }
}
