import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ourpro/bloc/customer_bloc.dart';
import 'package:ourpro/bloc/receiptBloc.dart';
import 'package:ourpro/model/ReceiptModel.dart';
import 'package:ourpro/model/customerModel.dart';
import 'package:ourpro/repo/ReceptRepo.dart';
import 'package:ourpro/widget/dialog.dart';

class NewReceipt extends StatefulWidget {
  @override
  State<NewReceipt> createState() => _NewReceiptState();
}

class _NewReceiptState extends State<NewReceipt> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _amountController = TextEditingController();
  DateTime? _selectedDate;

  // قائمة العملاء
  List<customerModel> _customers = [];
  int? _selectedCustomer;

  @override
  void initState() {
    super.initState();
    _fetchCustomers(); // جلب العملاء عند تحميل الشاشة
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  // جلب العملاء من قاعدة البيانات
  Future<void> _fetchCustomers() async {
    var bloc = context.read<customerBloc>();

    final customers = bloc.repository.getAll();
    _customers = await customers; // استدعاء دالة جلب العملاء
    setState(() {});
  }

  void _submitForm() {
    var _bloc = context.read<ReceptBloc>();
    if (_formKey.currentState!.validate() && _selectedCustomer != null) {
      final amount = double.tryParse(_amountController.text) ?? 0.0;
      final date = DateTime.now();
      var item = Receipt(
          customer_id: _selectedCustomer,
          amount: amount,
          date: date,
          status: 'pendding');
      _bloc.add(OnSubmit(item));
      // طباعة البيانات - يمكن استبدالها بالحفظ في قاعدة البيانات
      print('اسم العميل: $_selectedCustomer');
      print('المبلغ: $amount');
      print('التاريخ: ${date.toIso8601String()}');

      // إعادة تعيين النموذج
      _formKey.currentState!.reset();
      Navigator.pop(context);
    } else {
      // عرض رسالة خطأ إذا لم يتم اختيار العميل
      if (_selectedCustomer == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('يرجى اختيار العميل')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final keyboardSpace = MediaQuery.of(context).viewInsets.bottom;
    final screenWidth = MediaQuery.of(context).size.width;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 48, 16, keyboardSpace + 10),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.receipt),
                    SizedBox(
                      width: 3,
                    ),
                    Text(
                      'سند دفع:',
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                Divider(),
                SizedBox(
                  height: 30,
                ),
                // اختيار العميل من القائمة المنسدلة
                DropdownButtonFormField<int>(
                  value: _selectedCustomer,
                  items: _customers
                      .map((customer) => DropdownMenuItem<int>(
                            value: customer.id, // اسم العميل
                            child: Text(
                              customer.Name!,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall!
                                  .copyWith(fontWeight: FontWeight.bold),
                            ),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedCustomer = value;
                    });
                  },
                  decoration: InputDecoration(
                    labelText: 'اختر العميل',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: (value) {
                    if (value == null || value == 0) {
                      return 'يرجى اختيار العميل';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                // إدخال المبلغ
                TextFormField(
                  controller: _amountController,
                  decoration: InputDecoration(
                    labelText: 'المبلغ',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.monetization_on),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يرجى إدخال المبلغ';
                    }
                    if (double.tryParse(value) == null) {
                      return 'يرجى إدخال قيمة صحيحة';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 30),
                // زر الإرسال
                SizedBox(
                  width: screenWidth,
                  child: ElevatedButton.icon(
                    onPressed: _submitForm,
                    icon: Icon(
                      Icons.save,
                      color: Colors.white,
                    ),
                    label: Text('حفظ السند'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff1A1F71),
                      padding: EdgeInsets.symmetric(vertical: 8),
                      textStyle: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
