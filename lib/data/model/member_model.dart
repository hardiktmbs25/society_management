class MemberModel {
  String memberName;
  String gender;
  DateTime? dateOfBirth;
  String mobileNo;
  String emailId;
  String ? emergencyContact;
  String flatNo;
  String ? role;
  DateTime? joiningDate;
  String password;
  String? remarks;

  MemberModel({
    required this.memberName,
    required this.gender,
    this.dateOfBirth,
    required this.mobileNo,
    required this.emailId,
    this.emergencyContact,
    required this.flatNo,
    this.role,
    this.joiningDate,
    required this.password,
    this.remarks
  });

  factory MemberModel.fromJson(Map<String, dynamic> json) {
    return MemberModel(
        memberName: json['memberName'],
        gender: json['gender'],
        dateOfBirth: json['dateOfBirth'] ?? "",
        mobileNo: json['mobileNo'],
        emailId: json['emailId'],
        emergencyContact: json['emergencyContact'] ?? "",
        flatNo: json['flatNo'],
        role: json['role'] ?? "",
        joiningDate: json['joiningDate'] ?? "",
        password: json['password'],
        remarks: json['remarks'] ?? ""
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'memberName': memberName,
      'gender': gender,
      'dateOfBirth': dateOfBirth,
      'mobileNo': mobileNo,
      'emailId': emailId,
      'emergencyContact': emergencyContact,
      'joiningDate': joiningDate,
      'flatNo': flatNo,
      'role': role,
      'password': password,
      'remarks': remarks
    };
  }
}