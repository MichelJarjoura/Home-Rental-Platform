class RegisterModel {
  String firstName;
  String lastName;
  String? email;
  String phone;
  String date;
  String password;
  

  RegisterModel({
    required this.firstName,
    required this.lastName,
    this.email,
    required this.phone,
    required this.date,
    required this.password,
   
  });}