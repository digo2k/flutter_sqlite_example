import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseSqLite {
  Future<void> openConnection() async {
    final databasePath = await getDatabasesPath();
    final databaseFinalPath = join(databasePath, 'example.db');

    await openDatabase(
      databaseFinalPath,
      version: 1,
      onCreate: (db, version) {
        final batch = db.batch();
        batch.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            age INTEGER
          )
        ''');
        batch.commit();
      },
      onUpgrade: (db, oldVersion, version) {},
      onDowngrade: (db, oldVersion, newVersion) {},
    );
  }
}
