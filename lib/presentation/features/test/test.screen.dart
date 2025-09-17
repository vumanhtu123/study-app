import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_vn/core/base.screen.dart';

import 'cubit/test.cubit.dart';
import 'cubit/test.state.dart';

class LoginScreen extends BaseScreen<AuthCubit, AuthState> {
  const LoginScreen({super.key});

  @override
  Widget buildBody(BuildContext context, AuthState state) {
    final cubit = context.read<AuthCubit>();

    return BlocBuilder<AuthCubit, AuthState>(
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
        if (cubit.state.navigateToHome == true) {
          Future.microtask(() => context.go('/onboarding'));
        }
        return Column(
          children: [
            // Text("${cubit.state.getExtra("count")}"),
            // TextButton(onPressed: () => {cubit.increase()}, child: Text("Tăng")),
            // TextButton(onPressed: () => {cubit.uncrease()}, child: Text("Giảm")),
            Center(
              child: ElevatedButton(
                onPressed: () => {
                  // cubit.login("test@mail.com", "123456"),
                  cubit.goToOnboarding(),
                },
                child: const Text("Đăng nhập"),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  AuthCubit createCubit(BuildContext context) {
    return AuthCubit();
  }
}
