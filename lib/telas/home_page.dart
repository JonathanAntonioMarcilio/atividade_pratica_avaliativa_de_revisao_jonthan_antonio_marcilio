import 'package:flutter/material.dart';
import '../models/habit.dart';
import 'details_page.dart';
import '../widgets/app_drawer.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Habit> habits = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadHabits();
  }

  Future<void> loadHabits() async {

    setState(() {
      habits = [
        Habit(name: "Beber água", description: "Beber pelo menos 2 litros de água por dia."),
        Habit(name: "Estudar", description: "Estudar pelo menos 1 hora por dia."),
        Habit(name: "Exercitar-se", description: "Fazer exercícios físicos diariamente."),
      ];
      isLoading = false;
    });
  }

  void toggleHabit(int index, bool? value) {
    setState(() {
      habits[index].done = value ?? false;
    });
  }

  void goToDetails(Habit habit) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailsPage(habits: habits, selectedHabit: habit),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Meus Hábitos")),

      drawer: AppDrawer(habits: habits),

      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: habits.length,
              itemBuilder: (context, index) {
                final habit = habits[index];

                return ListTile(
                  leading: Checkbox(
                    value: habit.done,
                    onChanged: (value) => toggleHabit(index, value),
                  ),
                  title: Text(
                    habit.name,
                    style: TextStyle(
                      decoration: habit.done
                          ? TextDecoration.lineThrough
                          : null,
                      color: habit.done ? Colors.grey : Colors.black,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
