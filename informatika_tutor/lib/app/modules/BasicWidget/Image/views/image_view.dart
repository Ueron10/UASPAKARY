import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/image_controller.dart';
import 'SampleImage.dart';

class ImageView extends GetView<ImageController> {
  const ImageView({super.key});
  @override
  Widget build(BuildContext context) {
    return SampleImage();
  }
}
