import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseProvider {
  static const String po_name = "Name";
  static const String address = AutofillHints.postalAddress;
  static const String phone_number = AutofillHints.telephoneNumber;

  DatabaseProvider._();
  static final DatabaseProvider db = DatabaseProvider._();

  Database = _database;

  Future<Database> get database async {
    print("database getter called");

    if(_database != null) {
      return _database;
    }
    _database = await createDatabase();

    return _database;
  }

  Future<Database> createDatabase() async {
    String dbPath = await getDatabasesPath();

    return await openDatabase(
      join(dbPath, 'postOfficeDB.db'),
      version: 1,
      onCreate: (Database database, int version) async {}
  }
}
