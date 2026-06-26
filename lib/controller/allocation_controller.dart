import 'package:get/get.dart';
import 'package:resource_managment_app/model/allocation_model.dart';

import '../services/local_json_service.dart';

class AllocationController extends GetxController {
  @override
  void onInit() async {
    await getAllAllocation();
    super.onInit();
  }

  RxBool isLoading = false.obs;
  final RxList<AllocationModel> items = <AllocationModel>[].obs;

  Future<void> getAllAllocation() async {
    isLoading.value = true;

    final List<dynamic> data = await LocalJsonService().getAllAllocations();

    items.value = data
        .map((e) => AllocationModel.fromJson(e as Map<String, dynamic>))
        .toList();
    isLoading.value = false;
  }
}
