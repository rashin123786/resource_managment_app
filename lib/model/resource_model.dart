class ResourceModel {
  ResourceModel({
    required this.id,
    required this.name,
    required this.designation,
    required this.department,
    required this.experience,
    required this.skills,
    required this.email,
    required this.phone,
    required this.status,
    required this.avatar,
  });

  final int? id;
  final String? name;
  final String? designation;
  final String? department;
  final int? experience;
  final List<String> skills;
  final String? email;
  final String? phone;
  final String? status;
  final String? avatar;

  factory ResourceModel.fromJson(Map<String, dynamic> json) {
    return ResourceModel(
      id: json["id"],
      name: json["name"],
      designation: json["designation"],
      department: json["department"],
      experience: json["experience"],
      skills: json["skills"] == null
          ? []
          : List<String>.from(json["skills"]!.map((x) => x)),
      email: json["email"],
      phone: json["phone"],
      status: json["status"],
      avatar: json["avatar"],
    );
  }
}
