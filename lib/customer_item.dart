import 'package:flutter/material.dart';
import 'package:ourpro/data/customers_data.dart';


class CustomerItem extends StatelessWidget {
  const CustomerItem(this._customer, this._removeCustomer, {super.key});
  final customer _customer;
  final void Function(customer customer) _removeCustomer;

  @override
  Widget build(BuildContext context) {
    return Center();
  }
}
