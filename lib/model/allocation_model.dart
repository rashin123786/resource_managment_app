class AllocationModel {
  AllocationModel({
    required this.id,
    required this.resourceId,
    required this.projectId,
    required this.allocation,
    required this.startDate,
    required this.endDate,
  });

  final int? id;
  final int? resourceId;
  final int? projectId;
  final int? allocation;
  final DateTime? startDate;
  final DateTime? endDate;

  factory AllocationModel.fromJson(Map<String, dynamic> json) {
    return AllocationModel(
      id: json["id"],
      resourceId: json["resourceId"],
      projectId: json["projectId"],
      allocation: json["allocation"],
      startDate: DateTime.tryParse(json["startDate"] ?? ""),
      endDate: DateTime.tryParse(json["endDate"] ?? ""),
    );
  }
}
