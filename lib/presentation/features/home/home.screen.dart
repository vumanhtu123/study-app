import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_vn/presentation/home/cubit/home.state.dart';

import 'cubit/home.cubit.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.isSuccess) {
            return Center(child: Text("Xin chào ${state.userId}"));
          }
          if (state.error != null) {
            return Center(child: Text("Lỗi: ${state.error}"));
          }
          return Column(
            children: [
              // Text("${cubit.state.getExtra("count")}"),
              // TextButton(onPressed: () => {cubit.increase()}, child: Text("Tăng")),
              // TextButton(onPressed: () => {cubit.uncrease()}, child: Text("Giảm")),
              Center(
                child: ElevatedButton(
                  onPressed: () => cubit.login("test@mail.com", "123456"),
                  child: const Text("Đăng nhập"),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
