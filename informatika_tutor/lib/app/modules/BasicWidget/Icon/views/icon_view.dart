import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/icon_controller.dart';

import 'SampleIcon.dart';

class IconView extends GetView<IconController> {
  const IconView({super.key});
  @override
  Widget build(BuildContext context) {
    return SampleIcon();
  }
}
