import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ourpro/helper/workmanager.dart';

import 'package:ourpro/start_screen.dart';
import 'package:workmanager/workmanager.dart';

const String ACCESS_TOKEN = String.fromEnvironment("ACCESS_TOKEN");

void main() {
  WidgetsFlutterBinding.ensureInitialized();
// تهيئة WorkManager
  Workmanager().initialize(
    callbackDispatcher,
    isInDebugMode: true, // اجعلها false للإصدار النهائي
  );

  
  Workmanager().registerPeriodicTask(
    "syncTask",
    "syncReceipts",
    frequency: const Duration(minutes: 15), // أقل مدة هي 15 دقيقة
    constraints: Constraints(
      networkType: NetworkType.connected, // يعمل فقط عند توفر الإنترنت
    ),
  );

  runApp(StartScreen());
}
