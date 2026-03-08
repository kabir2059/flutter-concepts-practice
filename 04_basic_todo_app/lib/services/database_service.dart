import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:todo_app/models/task.dart';

class DatabaseService {
  static Database? _db;
  static final DatabaseService instance = DatabaseService._constructor();

  final String _taskTablename = "tasks";
  final String _taskIdColumnName = "id";
  final String _taskContentColumnName = "content";
  final String _taskStatusColumnName = "status";

  DatabaseService._constructor();

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await getDatabase();
    return _db!;
  }

  Future<Database> getDatabase() async {
    final databaseDirPath = await getDatabasesPath();
    final databasePath = join(databaseDirPath, 'todo_database.db');
    final database = await openDatabase(
      databasePath,
      version: 1,
      onCreate: (db, version) {
        db.execute('''CREATE TABLE $_taskTablename(
      $_taskIdColumnName INTEGER PRIMARY KEY,
      $_taskContentColumnName TEXT NOT NULL,
      $_taskStatusColumnName INTEGER NOT NULL

      )''');
      },
    );
    return database;
  }

  Future<void> addTask(String content) async {
    final db = await database;
    await db.insert(_taskTablename, {
      _taskContentColumnName: content,
      _taskStatusColumnName: 0,
    });
  }

  Future<List<Task>> getTask() async {
    final db = await database;
    final data = await db.query(_taskTablename);
    List<Task> tasks = data
        .map(
          (e) => Task(
            id: e["id"] as int,
            status: e["status"] as int,
            content: e["content"] as String,
          ),
        )
        .toList();
    return tasks;
  }

  void updateTaskStatus(int id, int status) async {
    final db = await database;
    await db.update(
      _taskTablename,
      {_taskStatusColumnName: status},
      where: 'id=?',
      whereArgs: [id],
    );
  }
}
