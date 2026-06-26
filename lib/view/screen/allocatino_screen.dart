import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/project_controller.dart';

class AllocatinScreen extends StatelessWidget {
  AllocatinScreen({super.key});
  final _allocationController = Get.put(ProjectController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Resource Allocations"), centerTitle: true),
    );
  }
}
