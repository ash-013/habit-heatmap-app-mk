import 'package:isar/isar.dart';

part 'habits.g.dart';

@Collection()
class Habits {
  // habit id
  Id id = Isar.autoIncrement;

  // habit name
  late String name;

  // completed days
  List<DateTime> completedDays = [];
}
