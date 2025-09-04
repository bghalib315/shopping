import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:ourpro/helper/local_database.dart';
import 'package:ourpro/model/customerModel.dart';

class CustomerRepository {
  late Dio dio;
  String url = "http://localhost:5004/api/Customer";
  CustomerRepository() {
    dio = Dio();
    dio.options.responseType = ResponseType.json;
  }

  Future<List<customerModel>> getAll() async {
    try {
      await Future.delayed(Duration(seconds: 1));
      var res = await SQL_Helper().getall("customer");
      List<customerModel> items = [];
      res!.forEach((e) {
        items.add(customerModel.fromJson(e));
      });
      for (int i = 0; i > items.length; i++) {
        print(
            '${items[i].Name} ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff');
      }
      return items;
    } catch (ex) {
      rethrow;
    }
  }

  Future<bool> add(customerModel obj) async {
    try {
      print('${obj.Name}');
      await Future.delayed(Duration(seconds: 1));
      var addRes = await SQL_Helper().insert("customer", obj.toJson());
      if (addRes > 0) {
        return true;
      } else {
        return false;
      }
    } catch (ex) {
      rethrow;
    }
  }

  Future<bool> delete(int id) async {
    try {
      await Future.delayed(Duration(seconds: 1));
      var addRes = await SQL_Helper().deleteById("customer", id);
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
      var addRes = await SQL_Helper().updateByID("customer", id, obj.toJson());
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
