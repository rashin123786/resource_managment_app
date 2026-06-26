import 'dart:convert';
import 'package:flutter/services.dart';

import '../core/constants/local_data.dart';

class LocalJsonService {
  Future<List<dynamic>> getResource() async {
    try {
      await Future.delayed(const Duration(seconds: 2));

      final List<dynamic> data = jsonDecode(resourceData);
      return data;
    } catch (e) {
      throw Exception('Error');
    }
  }

  Future<List<dynamic>> getProjects() async {
    try {
      await Future.delayed(const Duration(seconds: 2));

      final List<dynamic> data = jsonDecode(projectsData);
      return data;
    } catch (e) {
      throw Exception('Error');
    }
  }

  Future<List<dynamic>> getAllAllocations() async {
    try {
      await Future.delayed(const Duration(seconds: 2));

      final List<dynamic> data = jsonDecode(allocationData);
      return data;
    } catch (e) {
      throw Exception('Error');
    }
  }
}
