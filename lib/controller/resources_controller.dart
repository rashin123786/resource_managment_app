import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:resource_managment_app/core/constants/local_data.dart';
import 'package:resource_managment_app/model/resource_model.dart';
import 'package:resource_managment_app/services/local_json_service.dart';

class ResourcesController extends GetxController {
  @override
  void onInit() async {
    await getAllResource();
    super.onInit();
  }

  final searchController = TextEditingController();

  RxBool isLoading = false.obs;
  final RxList<ResourceModel> items = <ResourceModel>[].obs;

  Future<void> getAllResource() async {
    isLoading.value = true;

    final List<dynamic> data = await LocalJsonService().getResource();

    items.value = data
        .map((e) => ResourceModel.fromJson(e as Map<String, dynamic>))
        .toList();
    isLoading.value = false;
  }

  void search(String value) async {
    if (value.isEmpty) {
      await getAllResource();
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
