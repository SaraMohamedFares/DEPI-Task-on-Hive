import 'package:hive/hive.dart';
part 'expenseHive.g.dart';
@HiveType(typeId:0)
class ExpenseHive {
  @HiveField(0)
  String? id;

  @HiveField(1)
  DateTime date;

  @HiveField(2)
  double amount;

  @HiveField(3)
  String category;

  @HiveField(4)
  String note;

  ExpenseHive({
    this.id,
    required this.date,
    required this.amount,
    required this.category,
    required this.note,
  });
}
