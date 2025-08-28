// lib/habit.dart
class Habit {
  String title;
  bool isDone;
  int createdAt; // timestamp (ms) juste pour l'exemple si tu veux trier plus tard

  Habit({
    required this.title,
    this.isDone = false,
    int? createdAt,
  }) : createdAt = createdAt ?? DateTime.now().millisecondsSinceEpoch;

  // ---- sérialisation en Map (pour JSON) ----
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'isDone': isDone,
      'createdAt': createdAt,
    };
  }

  // ---- reconstruction depuis Map ----
  factory Habit.fromMap(Map<String, dynamic> map) {
    return Habit(
      title: map['title'] ?? '',
      isDone: map['isDone'] ?? false,
      createdAt: map['createdAt'] ?? DateTime.now().millisecondsSinceEpoch,
    );
  }
}
