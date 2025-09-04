import 'package:workmanager/workmanager.dart';
import 'package:dio/dio.dart';
import 'local_database.dart';

void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    print("Running background task: $task");

    try {
      // جلب السندات غير المزامنة من قاعدة البيانات
      final db = SQL_Helper();
      final unsyncedReceipts = await db.getUnsyncedReceipts();

      // إرسال السندات إلى السيرفر باستخدام Dio
      Dio dio = Dio();
      for (var receipt in unsyncedReceipts) {
        var dt2 = {
        "customer_id": receipt["customer_id"],
        "amount":receipt["amount"],
        "date": DateTime.now().toIso8601String(),
        "status": receipt["status"],
      };
        final response = await dio.post(
          'http://localhost:5004/api/Receipt',
          data: dt2,
        );
        if (response.statusCode == 200) {
          // تحديث حالة السند
          await db.updateReceiptStatus(receipt['id'], "Synced");
        }
      }
    } catch (e) {
      print('Error syncing receipts: $e');
    }

    return Future.value(true); // تشير إلى نجاح المهمة
  });
}
