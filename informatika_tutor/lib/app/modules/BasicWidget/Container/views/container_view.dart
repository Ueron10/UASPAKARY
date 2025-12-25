import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/container_controller.dart';
import 'SampleContainer.dart';

class ContainerView extends GetView<ContainerController> {
  const ContainerView({super.key});
  @override
  Widget build(BuildContext context) {
    return SampleContainer();
  }
}
