import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_vn/core/responsive.app.dart';

import 'bloc/base.cubit.dart';
import 'bloc/base.state.dart';

/// BaseScreen gắn với Cubit & State
abstract class BaseScreen<TCubit extends BaseCubit<TState>, TState extends BaseState>
    extends StatelessWidget {
  const BaseScreen({super.key});

  /// Tạo Cubit cho màn hình (override khi extends)
  TCubit createCubit(BuildContext context);

  /// Title cho AppBar
  String? get title => null;

  /// Có AppBar hay không
  bool get hasAppBar => true;

  /// UI mobile (phải override)
  Widget buildBody(BuildContext context, TState state);

  /// UI loading mặc định
  Widget buildLoading() => const Center(child: CircularProgressIndicator());

  /// UI khi có lỗi (mặc định hiển thị text)
  Widget buildError(String error) =>
      Center(child: Text(error, style: const TextStyle(color: Colors.red)));

  /// UI tablet (optional)
  Widget? buildTablet(BuildContext context, TState state) => null;

  /// UI desktop (optional)
  Widget? buildDesktop(BuildContext context, TState state) => null;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TCubit>(
      create: createCubit,
      child: BlocBuilder<TCubit, TState>(
        builder: (context, state) {
          return Scaffold(
            appBar: hasAppBar
                ? AppBar(
              title: Text(title ?? runtimeType.toString()),
              centerTitle: true,
            )
                : null,
            body: _buildContent(context, state),
          );
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context, TState state) {
    if (state.isLoading) {
      return buildLoading();
    }
    if (state.error != null) {
      return buildError(state.error!);
    }

    return Responsive(
      mobile: buildBody(context, state),
      tablet: buildTablet(context, state) ?? buildBody(context, state),
      desktop: buildDesktop(context, state) ?? buildBody(context, state),
    );
  }
}
