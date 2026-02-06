class ProfileModel {
  final int id;
  final String firstName;
  final String lastName;
  final String maidenName;
  final int age;
  final String gender;
  final String email;
  final String phone;
  final String username;
  final String birthDate;
  final String image;
  final String bloodGroup;
  final double height;
  final double weight;
  final String eyeColor;
  final String hairColor;
  final String hairType;
  final String address;
  final String city;
  final String country;
  final String university;
  final String companyName;
  final String companyDepartment;
  final String companyTitle;
  final String role;

  ProfileModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.maidenName,
    required this.age,
    required this.gender,
    required this.email,
    required this.phone,
    required this.username,
    required this.birthDate,
    required this.image,
    required this.bloodGroup,
    required this.height,
    required this.weight,
    required this.eyeColor,
    required this.hairColor,
    required this.hairType,
    required this.address,
    required this.city,
    required this.country,
    required this.university,
    required this.companyName,
    required this.companyDepartment,
    required this.companyTitle,
    required this.role,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json["id"],
      firstName: json["firstName"],
      lastName: json["lastName"],
      maidenName: json["maidenName"],
      age: json["age"],
      gender: json["gender"],
      email: json["email"],
      phone: json["phone"],
      username: json["username"],
      birthDate: json["birthDate"],
      image: json["image"],
      bloodGroup: json["bloodGroup"],
      height: json["height"].toDouble(),
      weight: json["weight"].toDouble(),
      eyeColor: json["eyeColor"],
      hairColor: json["hair"]["color"],
      hairType: json["hair"]["type"],
      address: json["address"]["address"],
      city: json["address"]["city"],
      country: json["address"]["country"],
      university: json["university"],
      companyName: json["company"]["name"],
      companyDepartment: json["company"]["department"],
      companyTitle: json["company"]["title"],
      role: json["role"],
    );
  }
}
