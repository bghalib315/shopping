import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:io';

class ConnectivityService {
  final Connectivity _connectivity = Connectivity();

  // متابعة التغييرات في حالة الاتصال بالإنترنت
  Stream<ConnectivityResult> get connectivityStream =>
      _connectivity.onConnectivityChanged;

  // التحقق من اتصال الإنترنت
  Future<bool> isConnected() async {
    try {
      // التحقق من نوع الاتصال (WiFi أو بيانات الجوال)
      var connectivityResult = await _connectivity.checkConnectivity();
      if (connectivityResult != ConnectivityResult.mobile &&
          connectivityResult != ConnectivityResult.wifi) {
        // لا يوجد اتصال
        return false;
      }
    } catch (e) {
      // في حال حدوث خطأ
      print("Error checking internet connection: $e");
    }
    return true;
  }
}
