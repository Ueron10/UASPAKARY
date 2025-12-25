import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/asset_image_controller.dart';

import 'SampleAssetImage.dart';

class AssetImageView extends GetView<AssetImageController> {
  const AssetImageView({super.key});
  @override
  Widget build(BuildContext context) {
    return SampleAssetImage();
  }
}
