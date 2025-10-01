import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class HabitTile extends StatelessWidget {
  final bool isCompleted;
  final String text;
  final void Function(bool?)? onChanged;
  final void Function(BuildContext)? editHabit;
  final void Function(BuildContext)? delteleHabit;
  const HabitTile(
      {super.key,
      required this.isCompleted,
      required this.text,
      this.onChanged,
      this.editHabit,
      this.delteleHabit});

  @override
  Widget build(BuildContext context) {
    return Slidable(
      endActionPane: ActionPane(motion: const StretchMotion(), children: [
        SlidableAction(
          onPressed: editHabit,
          icon: Icons.edit,
          backgroundColor: Colors.grey.shade800,
          borderRadius: BorderRadius.circular(12),
        ),
        SlidableAction(
          onPressed: delteleHabit,
          icon: Icons.delete,
          backgroundColor: Colors.red.shade700,
          borderRadius: BorderRadius.circular(12),
        ),
      ]),
      child: GestureDetector(
        onTap: () {
          HapticFeedback.vibrate();
          if (onChanged != null) {
            onChanged!(!isCompleted);
          }
        },
        child: Container(
            key: ValueKey(text),
            decoration: BoxDecoration(
              color: isCompleted
                  ? Colors.green
                  : Theme.of(context).colorScheme.secondary,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(
                text,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.inversePrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              leading: Checkbox(
                value: isCompleted,
                onChanged: onChanged,
                checkColor: Colors.black,
                activeColor: Colors.green,
                fillColor: WidgetStateProperty.all<Color>(Colors.white),
              ),
            )),
      ),
    );
  }
}
