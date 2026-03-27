import 'package:flutter/material.dart';
import '../models/habit.dart';
import '../widgets/app_drawer.dart';

class DetailsPage extends StatefulWidget {
  final List<Habit> habits;
  final Habit selectedHabit;

  DetailsPage({
    required this.habits,
    required this.selectedHabit,
  });

  @override
  _DetailsPageState createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  late Habit selectedHabit;

  @override
  void initState() {
    super.initState();
    selectedHabit = widget.selectedHabit;
  }

  void selectHabit(Habit habit) {
    setState(() {
      selectedHabit = habit;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detalhes dos Hábitos")),
      drawer: AppDrawer(
        habits: widget.habits,
        habit: selectedHabit,
      ),
      body: widget.habits.isEmpty
          ? Center(child: Text("Nenhum hábito encontrado"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: widget.habits.length,
                    itemBuilder: (context, index) {
                      final habit = widget.habits[index];
                      final isSelected = habit == selectedHabit;

                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.blue.shade100
                              : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ListTile(
                          title: Text(
                            habit.name,
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.black,
                            ),
                          ),
                          onTap: () => selectHabit(habit),
                          trailing: isSelected
                              ? Icon(Icons.check_circle, color: Colors.green)
                              : null,
                        ),
                      );
                    },
                  ),
                ),
                // Detalhes do hábito selecionado
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  color: Colors.grey.shade200,
                  child: Text(
                    selectedHabit.description.isNotEmpty
                        ? selectedHabit.description
                        : "Sem detalhes disponíveis.",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
    );
  }
}