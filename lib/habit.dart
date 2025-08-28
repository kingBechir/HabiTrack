// modèle d'une habitude

class Habit {
  String name; // nom de l'habitude (ex: sport, lecture...)
  bool isCompleted; // si elle est faite ou pas

  Habit({required this.name, this.isCompleted = false});
}
