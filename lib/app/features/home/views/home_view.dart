import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../translations/i18n_keys.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(trHomeTitle.tr),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          trHomeMessage.tr,
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
