import 'dart:io';
import 'dart:convert';
import 'task.dart';

class TaskManager {
  List<Task> tasks = [];
  final String filePath = 'tasks.json';

  // 1. เพิ่ม Task
  void addTask(String title) {
    int newId = tasks.isEmpty ? 1 : tasks.last.id + 1;
    tasks.add(Task(id: newId, title: title));
    print('เพิ่ม Task เรียบร้อย!');
  }

  // 2. แก้ไข Task
  void editTask(int id, String newTitle) {
    try {
      var task = tasks.firstWhere((t) => t.id == id);
      task.title = newTitle;
      print('แก้ไข Task สำเร็จ!');
    } catch (e) {
      print('ไม่พบ Task ID: $id');
    }
  }

  // 3. ค้นหา Task ตาม Title
  void searchTask(String query) {
    var results = tasks.where((t) => t.title.toLowerCase().contains(query.toLowerCase())).toList();
    if (results.isEmpty) {
      print('ไม่พบผลลัพธ์การค้นหา');
    } else {
      print('--- ผลการค้นหา ---');
      results.forEach(print);
    }
  }

  // 4. ลบ Task
  void deleteTask(int id) {
    tasks.removeWhere((t) => t.id == id);
    print('ลบ Task เรียบร้อย!');
  }

  // 5. Save/Load JSON
  Future<void> saveTasks() async {
    final file = File(filePath);
    final jsonString = jsonEncode(tasks.map((t) => t.toJson()).toList());
    await file.writeAsString(jsonString);
    print('บันทึกข้อมูลลงไฟล์ $filePath แล้ว');
  }

  Future<void> loadTasks() async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        final content = await file.readAsString();
        final List<dynamic> jsonData = jsonDecode(content);
        tasks = jsonData.map((item) => Task.fromJson(item)).toList();
        print('โหลดข้อมูลสำเร็จ (${tasks.length} รายการ)');
      }
    } catch (e) {
      print('เกิดข้อผิดพลาดในการโหลดไฟล์: $e');
    }
  }

  void showAll() {
    if (tasks.isEmpty) print('--- ไม่มี Task ในรายการ ---');
    else tasks.forEach(print);
  }
}

void main() async {
  var manager = TaskManager();
  await manager.loadTasks(); // โหลดข้อมูลเมื่อเริ่มโปรแกรม

  while (true) {
    print('\n=== Dart Task Manager ===');
    print('1. ดูทั้งหมด | 2. เพิ่ม | 3. แก้ไข | 4. ค้นหา | 5. ลบ | 6. บันทึก & ออก');
    stdout.write('เลือกเมนู: ');
    var choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        manager.showAll();
        break;
      case '2':
        stdout.write('ระบุชื่อ Task: ');
        var title = stdin.readLineSync() ?? '';
        manager.addTask(title);
        break;
      case '3':
        stdout.write('ระบุ ID ที่ต้องการแก้: ');
        var id = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
        stdout.write('ระบุชื่อใหม่: ');
        var newTitle = stdin.readLineSync() ?? '';
        manager.editTask(id, newTitle);
        break;
      case '4':
        stdout.write('คำค้นหา: ');
        var query = stdin.readLineSync() ?? '';
        manager.searchTask(query);
        break;
      case '5':
        stdout.write('ระบุ ID ที่ต้องการลบ: ');
        var id = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
        manager.deleteTask(id);
        break;
      case '6':
        await manager.saveTasks();
        print('ปิดโปรแกรม...');
        return;
      default:
        print('เลือกไม่ถูกต้อง!');
    }
  }
}