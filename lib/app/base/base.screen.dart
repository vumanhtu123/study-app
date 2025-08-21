import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/responsive/responsive.app.dart';
import 'base.controller.dart';

/// BaseScreen gắn chặt với BaseController để đồng bộ state
abstract class BaseScreen<T extends BaseController> extends GetView<T> {
  const BaseScreen({super.key});

  String? get title => null;
  bool get hasAppBar => true;

  /// UI mobile
  Widget buildBody(BuildContext context);

  Widget buildLoading() => const Center(child: CircularProgressIndicator());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: hasAppBar
          ? AppBar(
        title: Text(title ?? runtimeType.toString()),
        centerTitle: true,
      )
          : null,
      body: Obx(() {
        if (controller.isLoading) {
          return buildLoading();
        }
        return Responsive(
          mobile: buildBody(context),
          tablet: buildTablet(context) ?? buildBody(context),
          desktop: buildDesktop(context) ?? buildBody(context),
        );
      }),
    );
  }
}

Widget? buildTablet(BuildContext context) => null;
Widget? buildDesktop(BuildContext context) => null;
