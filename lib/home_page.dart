import 'package:flutter/material.dart';
import 'habit.dart';
import 'add_habit_page.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

// je mets un Stateful car la liste des habitudes doit changer
class _HomePageState extends State<HomePage> {
  List<Habit> habits = []; // liste d'habitudes vide au départ

  // fonction pour ajouter une habitude
  void addHabit(String name) {
    setState(() {
      habits.add(Habit(name: name)); // je mets une nouvelle habitude dans la liste
    });
  }

  // fonction pour changer l'état (faite / pas faite)
  void toggleHabit(int index) {
    setState(() {
      habits[index].isCompleted = !habits[index].isCompleted;
    });
  }

  // fonction pour supprimer une habitude
  void deleteHabit(int index) {
    setState(() {
      habits.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("HabiTrack"), // titre de l'app
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: habits.length, // nombre d'habitudes
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              habits[index].name,
              style: TextStyle(
                decoration: habits[index].isCompleted
                    ? TextDecoration.lineThrough // si c'est fait -> barré
                    : TextDecoration.none,
              ),
            ),
            leading: Checkbox(
              value: habits[index].isCompleted,
              onChanged: (val) {
                toggleHabit(index);
              },
            ),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                deleteHabit(index);
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newHabit = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddHabitPage()),
          );
          if (newHabit != null) {
            addHabit(newHabit);
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
