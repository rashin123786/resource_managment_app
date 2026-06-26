import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:resource_managment_app/model/project_model.dart';

import '../services/local_json_service.dart';

class ProjectController extends GetxController {
  @override
  void onInit() async {
    await getAllProjects();
    super.onInit();
  }

  final searchControllerText = TextEditingController();

  RxBool isLoading = false.obs;
  final RxList<ProjectModel> items = <ProjectModel>[].obs;

  Future<void> getAllProjects() async {
    isLoading.value = true;

    final List<dynamic> data = await LocalJsonService().getProjects();

    items.value = data
        .map((e) => ProjectModel.fromJson(e as Map<String, dynamic>))
        .toList();
    isLoading.value = false;
  }

  void search(String value) async {
    if (value.isEmpty) {
      await getAllProjects();
    } else {
      items.assignAll(
        items
            .where(
              (item) => item.name!.toLowerCase().contains(value.toLowerCase()),
            )
            .toList(),
      );
    }
  }
}
