class customerModel {
  customerModel({this.Name});
  customerModel.fromJson(dynamic json) {
    Name = json['Name'];
    id = json['id'];
  }
  int? id;
  String? Name;
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Name'] = Name;
    return map;
  }
}
