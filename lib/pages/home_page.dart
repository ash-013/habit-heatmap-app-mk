import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:habit_tracker/components/habit_tile.dart';
import 'package:habit_tracker/components/heat_map.dart';
import 'package:habit_tracker/components/my_drawer.dart';
import 'package:habit_tracker/database/habit_database.dart';
import 'package:habit_tracker/models/habits.dart';
import 'package:habit_tracker/util/habit_util.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    Provider.of<HabitDatabase>(context, listen: false).readHabits();
    super.initState();
  }

  final TextEditingController _textEditingController = TextEditingController();

  void _createNewHabit() {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: const Text('Add a new Habit'),
              content: TextField(
                controller: _textEditingController,
                decoration: const InputDecoration(
                    hintText: 'Create a new habit',
                    hintStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                        fontWeight: FontWeight.w400)),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    HapticFeedback.lightImpact();
                    _textEditingController.clear();
                  },
                  child:
                      const Text('Cancel', style: TextStyle(color: Colors.red)),
                ),
                TextButton(
                  onPressed: () {
                    HapticFeedback.mediumImpact();
                    String newHabit = _textEditingController.text;
                    if (newHabit.trim().isNotEmpty) {
                      context.read<HabitDatabase>().addHabit(newHabit.trim());
                      _textEditingController.clear();
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text('Habit updated to "$newHabit"')));
                    }
                    Navigator.pop(context);
                  },
                  child:
                      const Text('Save', style: TextStyle(color: Colors.green)),
                ),
              ],
            ));
  }

  void checkHabitOnOff(bool? value, Habits habit) {
    if (value != null) {
      context.read<HabitDatabase>().updateHabitCompletion(habit.id, value);
    }
  }

  void deleteHabitBox(Habits habit) {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: const Text('Delete Habit'),
              content: Text('Are you sure you want to delete "${habit.name}"?'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    HapticFeedback.lightImpact();
                  },
                  child: const Text('Cancel',
                      style: TextStyle(color: Colors.green)),
                ),
                TextButton(
                  onPressed: () {
                    HapticFeedback.mediumImpact();
                    context.read<HabitDatabase>().deleteHabit(habit.id);
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text('Deleted habit "${habit.name}"')));
                  },
                  child:
                      const Text('Delete', style: TextStyle(color: Colors.red)),
                ),
              ],
            ));
  }

  void editHabitBox(Habits habit) {
    _textEditingController.text = habit.name;
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              content: TextField(
                controller: _textEditingController,
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    HapticFeedback.lightImpact();
                    _textEditingController.clear();
                  },
                  child:
                      const Text('Cancel', style: TextStyle(color: Colors.red)),
                ),
                TextButton(
                  onPressed: () {
                    HapticFeedback.mediumImpact();
                    String updatedHabit = _textEditingController.text;
                    if (updatedHabit.trim().isNotEmpty) {
                      context
                          .read<HabitDatabase>()
                          .updateHabitName(habit.id, updatedHabit.trim());
                      _textEditingController.clear();
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text('Habit updated to "$updatedHabit"')));
                    }
                    Navigator.pop(context);
                  },
                  child:
                      const Text('Save', style: TextStyle(color: Colors.green)),
                ),
              ],
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        appBar: AppBar(),
        drawer: const MyDrawer(),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            HapticFeedback.mediumImpact();
            _createNewHabit();
          },
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(
              side: BorderSide(color: Theme.of(context).colorScheme.primary),
              borderRadius: BorderRadius.circular(30)),
          child: const Icon(Icons.add),
        ),
        body: ListView(children: [_buildHeatMap(), _buildHabitList()]));
  }

  Widget _buildHeatMap() {
    // database access
    final habitDatabase = context.watch<HabitDatabase>();
    // current habits
    List<Habits> currentHabits = habitDatabase.currentHabits;
    // heatmap UI
    return FutureBuilder<DateTime?>(
      future: habitDatabase.getFirstLaunchDate(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return CustomHeatMap(
            startDate: snapshot.data!,
            datasets: prepHeatMapDataSet(currentHabits),
          );
        } else {
          return Container();
        }
      },
    );
  }

  Widget _buildHabitList() {
    final habitDatabase = context.watch<HabitDatabase>();
    List<Habits> currentHabits = habitDatabase.currentHabits;
    return ListView.builder(
        itemCount: currentHabits.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          // Get the habit at this index
          final habit = currentHabits[index];
          bool isCompletedToday = isHabitCompletedToday(habit.completedDays);

          return HabitTile(
            key: ValueKey(habit.id),
            isCompleted: isCompletedToday,
            text: habit.name,
            onChanged: (value) => checkHabitOnOff(value, habit),
            editHabit: (context) => editHabitBox(habit),
            delteleHabit: (context) => deleteHabitBox(habit),
          );
        });
  }
}
