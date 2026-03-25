class Task {
  int id;
  String title;
  bool isCompleted;

  Task({required this.id, required this.title, this.isCompleted = false});

  // แปลง Task เป็น Map เพื่อเตรียมเซฟเป็น JSON
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'isCompleted': isCompleted,
      };

  // สร้าง Task จาก Map ที่โหลดมาจาก JSON
  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json['id'],
        title: json['title'],
        isCompleted: json['isCompleted'],
      );

  @override
  String toString() => '[$id] ${isCompleted ? "[✔]" : "[ ]"} $title';  
}