import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart';
import 'package:peace_radio/feature/course/core/model/notification_model.dart';
import 'package:sqflite/sqflite.dart';

// Database provider
final notificationDbProvider = Provider<NotificationDb>((ref) {
  return NotificationDb();
});

class NotificationDb{
  static const String _tableName = 'notifications';
  static const String _dbName = 'notifications.db';

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    } else {
      _database = await _initDatabase();
      return _database!;
    }
  }


  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), _dbName);
    return await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('''
            CREATE TABLE $_tableName (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                notification_id INTEGER,
                module_id INTEGER,
                title TEXT,
                body TEXT,
                time TEXT,
                is_active INTEGER,
                days TEXT
              )
            ''');
    });
  }

  // Create a notification
  Future<int> insertNotification(NotificationModel data) async {
    final db = await database;
    return await db.insert(_tableName, data.toJson());
  }

  Future<void> saveNotificationIfNotExists(NotificationModel data) async {
    final db = await database;

    final existing = await db.query(
      _tableName,
      where: 'module_id = ?',
      whereArgs: [data.moduleId],
    );
    if(existing.isEmpty) {
      await insertNotification(data);
    } else{
      await updateNotificationByModuleId(data.moduleId, data);
    }
  }


  // Get all notifications
  Future<List<NotificationModel>> getAllNotifications() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(_tableName);

    return maps.map((map) => NotificationModel.fromJson(map)).toList();
  }

  // get notifications by id
  Future<List<NotificationModel>> getNotificationsByModuleIds(List<int> moduleIds) async {
    final db = await database;

    if (moduleIds.isEmpty) return [];

    final placeholders = List.filled(moduleIds.length, '?').join(', ');
    final result = await db.query(
      _tableName,
      where: 'module_id IN ($placeholders)',
      whereArgs: moduleIds,
    );

    return result.map((map) => NotificationModel.fromJson(map)).toList();
  }


  // Update notification by module_id
  Future<int> updateNotificationByModuleId(int moduleId, NotificationModel newData) async {
    final db = await database;
    return await db.update(
      _tableName,
      newData.toJson(),
      where: 'module_id = ?',
      whereArgs: [moduleId],
    );
  }

  // Get notifications by module_id
  Future<List<Map<String, dynamic>>> getNotificationsByModuleId(int moduleId) async {
    final db = await database;
    return await db.query(
      _tableName,
      where: 'module_id = ?',
      whereArgs: [moduleId],
    );
  }

  // Delete notification by id
  Future<int> deleteNotificationById(int id) async {
    final db = await database;
    return await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Delete notifications by module_id
  Future<int> deleteNotificationsByModuleId(int moduleId) async {
    final db = await database;
    return await db.delete(
      _tableName,
      where: 'module_id = ?',
      whereArgs: [moduleId],
    );
  }

  Future<int> deleteDatabase() async {
    final db = await database;
    return await db.delete(_tableName);
  }
}