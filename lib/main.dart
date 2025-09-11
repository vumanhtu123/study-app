// main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_vn/app/di/di.dart';
import 'package:study_vn/presentation/features/home/cubit/home.cubit.dart';
import 'package:study_vn/presentation/features/home/home.screen.dart';

void main() {
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<AuthCubit>()),
        // thêm các cubit/bloc khác ở đây
      ],
      child: MaterialApp(
        title: 'Flutter Base with Cubit',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: LoginScreen(),
      ),
    );
  }
}
