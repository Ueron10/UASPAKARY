import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/network_image_controller.dart';
import 'SampleNetworkImage.dart';

class NetworkImageView extends GetView<NetworkImageController> {
  const NetworkImageView({super.key});
  @override
  Widget build(BuildContext context) {
    return SampleNetworkImage();
  }
}
