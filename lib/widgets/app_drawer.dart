import 'package:flutter/material.dart';
import '../telas/home_page.dart';
import '../telas/details_page.dart';
import '../models/habit.dart';

class AppDrawer extends StatelessWidget {
  final List<Habit> habits;
  final Habit? habit;

  AppDrawer({required this.habits, this.habit});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              "Menu",
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            title: Text("Tela Principal"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => HomePage()),
              );
            },
          ),
          ListTile(
            title: Text("Detalhes"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailsPage(
                    habits: habits,
                    selectedHabit:
                        habit ??
                        (habits.isNotEmpty
                            ? habits.first
                            : Habit(name: "Nenhum")),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
