import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:ourpro/helper/local_database.dart';
import 'package:ourpro/model/ReceiptModel.dart';
import 'package:ourpro/model/customerModel.dart';
//http://basharghaleb-001-site1.qtempurl.com/api/Receipt
class ReceptRepository {
  late Dio dio;
  String url = 'http://localhost:5004/api/Receipt';
  ReceptRepository() {
    dio = Dio();
    dio.options.responseType = ResponseType.json;
  }
  Future<List<Receipt>> getAll() async {
    try {
      await Future.delayed(const Duration(seconds: 1));
      var res = await SQL_Helper().getRecept();
      List<Receipt> items = [];
      res!.forEach((e) {
        items.add(Receipt.fromJson(e));
      });
      return items;
    } catch (ex) {
      rethrow;
    }
  }

  Future<bool> addlocal(Receipt obj) async {
    try {
      await Future.delayed(Duration(seconds: 1));
      var addRes = await SQL_Helper().insert("receipts", obj.toJson());
      if (addRes > 0) {
        return true;
      } else {
        return false;
      }
    } catch (ex) {
      rethrow;
    }
  }

  Future<bool> addServer(Receipt obj) async {
    try {
      await Future.delayed(const Duration(seconds: 1));
      var dt2 = {
        "customer_id": obj.customer_id,
        "amount": obj.amount,
        "date": DateTime.now().toIso8601String(),
        "status": obj.status,
      };
      var response = await dio.post(url, data: dt2);
      if (response.statusCode == 200) {
        var dt = response.data as bool;
        //   if (dt) {
        //  //sendConfirmationEmail(obj.Email!, obj.Verfiycode!);
        //   }
        return dt;
      }
      print('Error: ${response!.data}');
      print('Status Code: ${response!.statusCode}');
      throw Exception("Response Error With Code ${response.statusMessage}");
    } on DioException catch (e) {
      if (e.response != null) {
        print('Error: ${e.response!.data}');
        print('Status Code: ${e.response!.statusCode}');
      } else {
        print('Error sending request: ${e.message}');
      }
      rethrow;
    }
  }

  Future<bool> delete(int id) async {
    try {
      await Future.delayed(Duration(seconds: 1));
      var addRes = await SQL_Helper().deleteById("receipts", id);
      if (addRes > 0) {
        return true;
      } else {
        return false;
      }
    } catch (ex) {
      rethrow;
    }
  }

  Future<bool> update(customerModel obj, int id) async {
    try {
      await Future.delayed(Duration(seconds: 1));
      var addRes = await SQL_Helper().updateByID("receipts", id, obj.toJson());
      if (addRes > 0) {
        return true;
      } else {
        return false;
      }
    } catch (ex) {
      rethrow;
    }
  }
}
