import 'dart:typed_data';

class UsersModel {
  UsersModel({this.name, this.password, this.image});
  UsersModel.fromJson(dynamic json) {
    name = json['name'];
    password = json['Password'];
    image = json['image'];
    id = json['id'];
  }
  int? id;
  String? name;
  String? password;
  String? image;
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['password'] = password;
    map['image'] = image;
    return map;
  }
}
