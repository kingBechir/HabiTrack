// j'importe pour convertir en JSON (encode/decode)
import 'dart:convert';

// j'importe le matériel Flutter
import 'package:flutter/material.dart';

// j'importe shared_preferences pour stocker en local
import 'package:shared_preferences/shared_preferences.dart';

// j'importe mon modèle Habit et la page d'ajout
import 'habit.dart';
import 'add_habit_page.dart';

// page d’accueil avec stats + liste + bouton d’ajout
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// j’utilise un StatefulWidget car la liste va changer
class _HomePageState extends State<HomePage> {
  // ma liste d’habitudes (en mémoire)
  final List<Habit> _habits = [];

  // clé unique pour stocker dans SharedPreferences
  static const String _storageKey = 'habits_v1';

  @override
  void initState() {
    super.initState();
    _loadHabits(); // au démarrage je charge ce qui a été sauvegardé
  }

  // ----------------- PERSISTENCE -----------------

  // je sauvegarde la liste dans le téléphone (local)
  Future<void> _saveHabits() async {
    final prefs = await SharedPreferences.getInstance();

    // je transforme List<Habit> -> List<Map> -> String JSON
    final String jsonString =
        jsonEncode(_habits.map((h) => h.toMap()).toList());

    await prefs.setString(_storageKey, jsonString);
  }

  // je charge la liste depuis le téléphone (local)
  Future<void> _loadHabits() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(_storageKey);

    if (jsonString == null) return; // si rien de stocké, je ne fais rien

    // je reconvertis le JSON -> List<Map>
    final List decoded = jsonDecode(jsonString) as List;

    setState(() {
      _habits
        ..clear()
        ..addAll(decoded
            .map((m) => Habit.fromMap(m as Map<String, dynamic>))
            .toList());
    });
  }

  // ----------------- ACTIONS -----------------

  // ouvrir la page d’ajout et récupérer le titre
  Future<void> _addHabit() async {
    final String? title = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const AddHabitPage()),
    );

    if (title == null || title.trim().isEmpty) return;

    setState(() {
      _habits.add(Habit(title: title.trim()));
    });
    _saveHabits(); // je sauvegarde après l’ajout
  }

  // cocher/décocher une habitude
  void _toggleHabit(int index) {
    setState(() {
      _habits[index].isDone = !_habits[index].isDone;
    });
    _saveHabits(); // je sauvegarde après la modif
  }

  // supprimer une habitude
  void _deleteHabit(int index) {
    setState(() {
      _habits.removeAt(index);
    });
    _saveHabits(); // je sauvegarde après la suppression
  }

  // ----------------- STATS -----------------

  int get _doneCount => _habits.where((h) => h.isDone).length; // nb terminées
  int get _totalCount => _habits.length; // nb total

  // ----------------- UI -----------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // une appbar simple
      appBar: AppBar(
        title: const Text('HabiTrack'),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),

      // bouton flottant pour ajouter
      floatingActionButton: FloatingActionButton(
        onPressed: _addHabit,
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add),
      ),

      // le corps de la page
      body: Column(
        children: [
          // header avec 2 petites cartes de stats
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: _StatCard(
                    label: 'Terminées',
                    value: _doneCount,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    label: 'Total',
                    value: _totalCount,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
          ),

          // la liste des habitudes
          Expanded(
            child: _habits.isEmpty
                ? const Center(
                    child: Text(
                      'Ajoute ta première habitude avec le bouton “+”',
                      style: TextStyle(color: Colors.black54),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    itemCount: _habits.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final h = _habits[index];
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 8,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: ListTile(
                          leading: Checkbox(
                            value: h.isDone,
                            onChanged: (_) => _toggleHabit(index),
                            activeColor: Colors.deepPurple,
                          ),
                          title: Text(
                            h.title,
                            style: TextStyle(
                              decoration: h.isDone
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              color: h.isDone ? Colors.grey : Colors.black,
                            ),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline,
                                color: Colors.redAccent),
                            onPressed: () => _deleteHabit(index),
                          ),
                          onTap: () => _toggleHabit(index),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      // petit fond doux
      backgroundColor: const Color(0xFFF6F6FB),
    );
  }
}

// une petite carte pour afficher une stat (réutilisable)
class _StatCard extends StatelessWidget {
  final String label; // texte (ex: Terminées)
  final int value;    // valeur (ex: 3)
  final Color color;  // couleur (ex: vert)

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: color.withOpacity(.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(.3)),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$value',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: _darken(color),
                )),
            const SizedBox(height: 4),
            Text(label,
                style: TextStyle(
                  color: _darken(color),
                )),
          ],
        ),
      ),
    );
  }

  // petite aide pour foncer la couleur
  Color _darken(Color c, [double amount = .2]) {
    final hsl = HSLColor.fromColor(c);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0, 1.0));
    return hslDark.toColor();
  }
}
