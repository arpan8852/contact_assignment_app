import 'dart:io';

import 'package:contact_assignment_app/presentation/model/contact_model.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  DbHelper._(); // private constructor

  static final DbHelper getInstance =
      DbHelper._(); // one instance of class (singelton class)

  static const String DB_NAME = 'contact.db';
  static const String TABLE_CONTACT = 'contacts';

  static const String COLUMN_CONTACT_SNO = 'sno';
  static const String COLUMN_CONTACT_NAME = 'name';

  static const String COLUMN_CONTACT_EMAIL = 'email';

  static const String COLUMN_CONTACT_PNUMBER = 'pNumber';

  Database? myDB;

  //if database already created then return database else create new database
  Future<Database> getDB() async {
    myDB = myDB ??= await openDB();
    return myDB!;

    // if (myDB != null) {
    //   return myDB!;
    // } else {
    //   myDB = await openDB();
    //   return myDB!;
    // }
  }

  Future<Database> openDB() async {
    final Directory appDir = await getApplicationDocumentsDirectory();
    final String dirPath = join(appDir.path, DB_NAME);
    //create table

    return await openDatabase(
      dirPath,
      version: 1,
      onCreate: (db, version) {
        //create contact table
        db.execute(
          'create table $TABLE_CONTACT ($COLUMN_CONTACT_SNO integer primary key autoincrement, $COLUMN_CONTACT_NAME text , $COLUMN_CONTACT_EMAIL text , $COLUMN_CONTACT_PNUMBER text, isFavorite INTEGER DEFAULT 0)',
        );
      },
    );
  }

  //get all contact
  Future<List<ContactModel>> getAllContacts() async {
    var db = await getDB();
    // select * from contacts
    List<Map<String, dynamic>> data = await db.query(TABLE_CONTACT);
    var allContacts = data.map((e) {
      return ContactModel.fromJson(e);
    }).toList();
    return allContacts;
  }

  //add contact
  Future<bool> addContact(ContactModel contactModel) async {
    var db = await getDB();
    int rowAffected = await db.insert(TABLE_CONTACT, contactModel.toJson());
    return rowAffected > 0;
  }

  //update contact
  Future<bool> updateContact(ContactModel contactModel) async {
    var db = await getDB();
    int rowAffected = await db.update(
      TABLE_CONTACT,
      contactModel.toJson(),
      where: '$COLUMN_CONTACT_SNO = ?',
      whereArgs: [contactModel.sno],
    );
    return rowAffected > 0;
  }

  //delete contact
  Future<bool> deleteContact(ContactModel contactModel) async {
    var db = await openDB();
    int rowAffected = await db.delete(
      TABLE_CONTACT,
      where: '$COLUMN_CONTACT_SNO = ?',
      whereArgs: [contactModel.sno],
    );
    return rowAffected > 0;
  }

  //favorite contact
  Future<bool> toggleFavorite(
  ContactModel contactModel,
) async {
   var db = await openDB();
   int rowAffected = await db.update(TABLE_CONTACT, {
     'isFavorite':
          contactModel.isFavorite ? 0 : 1,
   },
    where: '$COLUMN_CONTACT_SNO = ?',
    whereArgs: [contactModel.sno],);
    return rowAffected > 0;

}
}
