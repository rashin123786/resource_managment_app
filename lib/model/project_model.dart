class ProjectModel {
  ProjectModel({
    required this.id,
    required this.name,
    required this.client,
    required this.status,
    required this.startDate,
    required this.endDate,
    required this.description,
  });

  final int? id;
  final String? name;
  final String? client;
  final String? status;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? description;

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json["id"],
      name: json["name"],
      client: json["client"],
      status: json["status"],
      startDate: DateTime.tryParse(json["startDate"] ?? ""),
      endDate: DateTime.tryParse(json["endDate"] ?? ""),
      description: json["description"],
    );
  }
}
