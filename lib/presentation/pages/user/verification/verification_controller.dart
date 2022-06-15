import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerificationController extends GetxController {
  final Rx<TextEditingController> nameController = TextEditingController().obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onClose() {
    nameController.value.dispose();
    super.onClose();
  }
}
