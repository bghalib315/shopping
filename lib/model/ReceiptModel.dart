class Receipt {
  int? id;
  int? customer_id;
  double? amount;
  DateTime? date;
  String? status;
 String? customer_name;
  Receipt({
    required this.customer_id,
    required this.amount,
    required this.date,
    required this.status,
  });

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};

    map['customer_id'] = customer_id;
    map['amount'] = amount;
    map['date'] = date!.toIso8601String();
    map['status'] = status;
    return map;
  }

  Receipt.fromJson(dynamic json) {
    id = json['id'];
    customer_id = json['customer_id'];
    amount = json['amount'];
    date = DateTime.parse(json['date']);
    status = json['status'];
    customer_name = json['customer_name'];
  }
}
