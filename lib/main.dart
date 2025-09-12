// main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:study_vn/app/di/di.dart';
import 'package:study_vn/presentation/features/home/cubit/home.cubit.dart';

import 'core/routes.dart';

void main() {
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = AuthCubit();
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<AuthCubit>()),
        // thêm các cubit/bloc khác ở đây
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        // kích thước design gốc (ví dụ iPhone X)
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp.router(
            routerConfig: AppRouter.router(authCubit),
            debugShowCheckedModeBanner: false,
            theme: ThemeData(primarySwatch: Colors.blue),
          );
        },
      ),
    );
  }
}
