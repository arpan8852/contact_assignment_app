class ContactModel {
  final String name;
  final String email;
  final String pNumber;
  final int? sno;
  final bool isFavorite;

  ContactModel({
    required this.name,
    required this.email,
    required this.pNumber,
    this.sno,
    this.isFavorite = false,
  });

  factory ContactModel.fromJson(Map<String, dynamic> json) {
    return ContactModel(
      name: json['name'],
      email: json['email'],
      pNumber: json['pNumber'],
      sno: json['sno'],
      isFavorite: json['isFavorite'] == 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'pNumber': pNumber,
      'isFavorite': isFavorite ? 1 : 0,
    };
  }
}
