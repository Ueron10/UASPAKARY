import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/text_controller.dart';

import 'SampleText.dart';

class TextView extends GetView<TextController> {
  const TextView({super.key});
  @override
  Widget build(BuildContext context) {
    return SampleText();
  }
}
