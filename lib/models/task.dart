// Task Model สำหรับเก็บข้อมูลแต่ละ Task
class Task {
  final String id;
  String title;
  String description;
  String imagePath;
  bool isLiked;
  bool isCompleted;
  final DateTime createdAt;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.imagePath = '',
    this.isLiked = false,
    this.isCompleted = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Factory constructor สำหรับสร้าง Task ใหม่พร้อม ID อัตโนมัติ
  factory Task.create({
    required String title,
    String description = '',
    String imagePath = '',
    bool isLiked = false,
  }) {
    return Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      imagePath: imagePath,
      isLiked: isLiked,
    );
  }

  // สร้าง copy ของ Task พร้อมแก้ไขบางค่า
  Task copyWith({
    String? title,
    String? description,
    String? imagePath,
    bool? isCompleted,
    bool? isLiked,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      imagePath: imagePath ?? this.imagePath,
      isLiked: isLiked ?? this.isLiked,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt,
    );
  }

  @override
  String toString() {
    return 'Task(id: $id, title: $title, isCompleted: $isCompleted, isLiked: $isLiked)';
  }
}
