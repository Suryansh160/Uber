import 'package:firebase_database/firebase_database.dart';

class UserModel {
  String? uid;
  String? name;
  String? email;
  String? phone;
  String? address;

  UserModel({
    this.uid,
    this.name,
    this.email,
    this.phone,
    this.address,
  });

  /// factory constructor (CORRECT)
  factory UserModel.fromSnapshot(DataSnapshot snap) {
    final data = snap.value as Map<dynamic, dynamic>;

    return UserModel(
      uid: data['uid'],
      name: data['name'],
      email: data['email'],
      phone: data['phone'],
      address: data['address'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
    };
  }
}
