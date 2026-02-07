import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class Dbclasess {
  static Database? db;
  Future get dbfunction async {
    if (db != null) {
      return db;
    } else {
      db = await intilizeddb();
      return db;
    }
  }

  Future intilizeddb() async {
    String datapath = await getDatabasesPath();
    String path = join(datapath, 'amer.db');
    Database mydb = await openDatabase(
      path,
      onCreate: (Database db, int version) {
        db.execute(
          'CREATE TABLE user (id INTEGER PRIMARY KEY, name TEXT, email TEXT )',
        );
      },
      version: 7,
      onUpgrade: _onupgrad,
    );
    return mydb;
  }

  _onupgrad(Database db, int oldvrsion, int newversion) {
    db.execute("DROP TABLE IF EXISTS user");
    db.execute(
      'CREATE TABLE user (id TEXT PRIMARY KEY, name TEXT, email TEXT, role TEXT)',
    );
  }

  readdata(String sql) async {
    Database mydb = await dbfunction;
    List<Map> response = await mydb.rawQuery(sql);
    return response;
  }

  updatedata(String sql) async {
    Database mydb = await dbfunction;
    int response = await mydb.rawUpdate(sql);
    return response;
  }

  deletdata(String sql) async {
    Database mydb = await dbfunction;
    int response = await mydb.rawDelete(sql);
    return response;
  }

  insertdata(String sql) async {
    Database mydb = await dbfunction;
    int response = await mydb.rawInsert(sql);
    return response;
  }

  mydeletdatabase() async {
    String datapath = await getDatabasesPath();
    String path = join(datapath, 'amer.db');
    await deleteDatabase(path);
  }
}
