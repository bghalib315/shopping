import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ourpro/bloc/customer_bloc.dart';
import 'package:ourpro/model/customerModel.dart';
import 'package:ourpro/widget/dialog.dart';

class NewCustomer extends StatefulWidget {
  NewCustomer(this.custId, this.custName, {super.key});
  //final void Function(customer customer) addCustomer;
  final int custId;
  final String custName;
  @override
  State<NewCustomer> createState() => _NewCustomerState();
}

class _NewCustomerState extends State<NewCustomer> {
  final _nameController = TextEditingController();
  bool isUpdate = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.custName != '') {
      _nameController.text = widget.custName;
      isUpdate = true;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submitCustomerData() async {
    var _bloc = context.read<customerBloc>();
    if (_nameController.text.trim().isEmpty) {
      GetErrorDialog(
        context,
        'Invalid input',
        const Text('please make sure'),
        () {},
      );
      return;
    }
    // widget.addCustomer(customer(name: _nameController.text));
    var cus1 = customerModel(
      Name: _nameController.text,
    );
    if (isUpdate) {
      _bloc.add(
        updateCustomer(cus1, widget.custId),
      );
    } else {
      var address = _bloc.add(
        Submit(cus1),
      );
    }

    Navigator.pop(context);

    // rite show dialog error
  }

  @override
  Widget build(BuildContext context) {
    final keyboardSpace = MediaQuery.of(context).viewInsets.bottom;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          16,
          48,
          16,
          16,
        ),
        child: Column(
          children: [
            TextFormField(
              controller: _nameController,
              maxLength: 50,
              keyboardType: TextInputType.name,
              decoration: InputDecoration(
                label: Text(
                  'الاسم',
                  style: Theme.of(context).textTheme.titleSmall!,
                  textDirection: TextDirection.rtl,
                ),
              ),
            ),
            Row(
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('الغاء'),
                ),
                ElevatedButton(
                  onPressed: _submitCustomerData,
                  child: const Text('حفظ'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
