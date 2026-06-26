import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:resource_managment_app/controller/bottom_nav_controller.dart';
import 'package:resource_managment_app/view/screen/allocatino_screen.dart';
import 'package:resource_managment_app/view/screen/project_screen.dart';
import 'package:resource_managment_app/view/screen/resource_screen.dart';

class BottomWidget extends StatelessWidget {
  BottomWidget({super.key});
  final List<Widget> screens = [
    ResourceScreen(),
    ProjectScreen(),
    AllocatinScreen(),
  ];
  final controller = Get.put(BottomNavController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value,
          children: screens,
        ),
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Resource'),

            BottomNavigationBarItem(
              icon: Icon(Icons.file_copy),
              label: 'Projects',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.share_arrival_time),
              label: 'Allocations',
            ),
          ],
          currentIndex: controller.selectedIndex.value,
          onTap: controller.changeTab,
        ),
      ),
    );
  }
}
