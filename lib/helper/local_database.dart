import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;

class SQL_Helper {
  static SQL_Helper? dbHelper;
  static Database? _database;

  SQL_Helper._createInstance();

  factory SQL_Helper() {
    dbHelper ??= SQL_Helper._createInstance();
    return dbHelper as SQL_Helper;
  }

  Future<Database> get database async {
    _database ??= await initializedDatabase();
    return _database as Database;
  }

  Future<Database> initializedDatabase() async {
    int dbver = 1;
    final dbFolder = await getExternalStorageDirectory();
    final dbPath = p.join(dbFolder!.path, "Database");
    Directory dbFolderDir = await Directory(dbPath).create();
    final file = File(p.join(dbFolderDir.path, 'Bashar.db'));
    var myAppDb = await openDatabase(
      file.path,
      version: dbver,
      onCreate: createDatabase,
    );
    return myAppDb;
  }

  String userTB =
      'CREATE TABLE user (id INTEGER PRIMARY KEY AUTOINCREMENT,Name TEXT,Password TEXT,perm INTEGER,image BLOB)';
  String customerTB =
      'CREATE TABLE customer (id INTEGER PRIMARY KEY AUTOINCREMENT,Name TEXT,Phone TEXT)';
  String receiptsTB =
      'CREATE TABLE receipts (id INTEGER PRIMARY KEY AUTOINCREMENT,customer_id INTEGER, amount double,date TEXT,status TEXT,FOREIGN KEY (customer_id) REFERENCES customer(id) )';
  void createDatabase(Database db, int version) async {
    try {
      await db.execute(userTB);
      await db.execute(customerTB);
      await db.execute(receiptsTB);
    } catch (e) {
      print('createExp:- ' + e.toString());
    }
  }

  Future<int> insertReceipt(Map<String, dynamic> receipt, String TB) async {
    Database db = await database;
    try {
      Database db = await database;
      var res = await db.insert('receipts', receipt,
          conflictAlgorithm: ConflictAlgorithm.replace);
      return res;
    } on Exception catch (e) {
      print("EXP in Insert : ${e}");
      return 0;
    }
  }
  Future<List<Map<String, dynamic>>?> getall(String tbl) async {
    try {
      Database db = await database;
      var res = await db.query(tbl);
      return res;
    } on Exception catch (e) {
      print("EXP in Insert : ${e}");
      return null;
    }
  }
  Future<List<Map<String, dynamic>>?> getRecept() async {
    try {
      Database db = await database;
      final res = await db.rawQuery(
          'SELECT i.id,c.name AS customer_name,i.amount,i.date,i.customer_id,i.status'
          ' FROM receipts i JOIN customer c ON i.customer_id = c.id ');
      return res ?? [];
    } on Exception catch (e) {
      print("EXP in select : ${e}");
      return null;
    }
  }
Future<int> insert(String tbl, Map<String, dynamic> obj) async {
    try {
      Database db = await database;
      var res = await db.insert(tbl, obj);
      return res;
    } on Exception catch (e) {
      print("EXP in Insert : ${e}");
      return 0;
    }
  }
  Future<List<Map<String, dynamic>>> getUnsyncedReceipts() async {
    final db = await database;
    return await db
        .query('receipts', where: 'status = ?', whereArgs: ['Pending']);
  }

  Future<void> updateReceiptStatus(int id, String status) async {
    final db = await database;
    await db.update(
      'receipts',
      {'status': status},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
  Future<int> updateByID(
      String tbl, int Id, Map<String, dynamic> updateData) async {
    try {
      Database db = await database;
      var res =
          await db.update(tbl, updateData, where: 'id = ?', whereArgs: [Id]);
      if (res > 0) {
        return 1;
      } else {
        return 0;
      }
    } on Exception catch (e) {
      print("EXP:${e}");
      return 0;
    }
  }
   Future<int> deleteById(String tbl, int Id) async {
    Database db = await database;
    var res = await db.delete(tbl, where: 'id = ?', whereArgs: [Id]);
    if (res > 0) {
      return res;
    } else {
      return 0;
    }
  }
}
