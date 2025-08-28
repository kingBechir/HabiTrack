import 'package:flutter/material.dart';

// écran pour créer une nouvelle habitude
class AddHabitPage extends StatefulWidget {
  // on renverra le texte au caller
  const AddHabitPage({super.key});

  @override
  State<AddHabitPage> createState() => _AddHabitPageState();
}

class _AddHabitPageState extends State<AddHabitPage> {
  // contrôleur du champ texte
  final TextEditingController _ctrl = TextEditingController();

  // petite clé pour le form (optionnel mais propre)
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // je clean le contrôleur
    _ctrl.dispose();
    super.dispose();
  }

  // quand on valide
  void _submit() {
    // je valide le form (juste non vide)
    if (_formKey.currentState?.validate() ?? false) {
      // je renvoie le titre au précédent écran
      Navigator.of(context).pop(_ctrl.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    // UI très simple
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nouvelle habitude'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey, // je relie le form
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // champ texte pour le nom
              TextFormField(
                controller: _ctrl,
                decoration: const InputDecoration(
                  labelText: 'Nom de l’habitude',
                  border: OutlineInputBorder(),
                ),
                // simple règle : pas vide
                validator: (v) =>
                    (v == null || v.trim().isEmpty)
                        ? 'Merci de saisir un nom'
                        : null,
                onFieldSubmitted: (_) => _submit(), // enter = valider
              ),
              const SizedBox(height: 12),
              // bouton valider
              ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.check),
                label: const Text('Ajouter'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
