import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:ourpro/helper/local_database.dart';
import 'package:ourpro/model/usersModel.dart';


class UserRepository {
  late Dio dio;
  String url = "http://192.168.226.158:5004/api/User";

  UserRepository() {
    dio = Dio();
    dio.options.responseType = ResponseType.json;
    dio.options.receiveTimeout = const Duration(seconds: 10);
  }
  Future<List<UsersModel>> getAll() async {
    try {
      await Future.delayed(const Duration(seconds: 1));
      var response = await dio.get(url);
      if (response.statusCode == 200) {
        var dt = response.data as List;
        List<UsersModel> items = [];
        dt.forEach((e) {
          items.add(UsersModel.fromJson(e));
        });
        return items;
      }
      throw Exception("Response Error With Code ${response.statusMessage}");
    } catch (ex) {
      rethrow;
    }
  }

// Future<List<UsersModel>> getAll() async {
//     try {
//       await Future.delayed(const Duration(seconds: 1));
//       var res = await SQL_Helper().getall("user");
//       List<UsersModel> items = [];
//       res!.forEach((e) {
//         items.add(UsersModel.fromJson(e));
//       });
//       return items;
//     } catch (ex) {
//       rethrow;
//     }
//   }
  Future<bool> add(UsersModel obj) async {
    try {
      await Future.delayed(Duration(seconds: 1));
      var addRes = await SQL_Helper().insert("user", obj.toJson());
      if (addRes > 0) {
        return true;
      } else {
        return false;
      }
    } catch (ex) {
      rethrow;
    }
  }

  Future<bool> update(UsersModel obj, int id) async {
    try {
      await Future.delayed(Duration(seconds: 1));
      var addRes = await SQL_Helper().updateByID("user", id, obj.toJson());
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
      var addRes = await SQL_Helper().deleteById("user", id);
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
