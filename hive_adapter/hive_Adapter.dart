import 'package:depi/db/hive_adapter/expenseHive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HiveAdapter {
  static Box<ExpenseHive>? _box;

  Future<void> initDatabase() async {
    await Hive.initFlutter();
    Hive.registerAdapter(ExpenseHiveAdapter());
    _box = await Hive.openBox<ExpenseHive>('ExpenseAdapter');
  }

  Future<void> insertNewExpense(ExpenseHive expense) async {
    expense.id = DateTime.now().millisecondsSinceEpoch.toString();
    await _box?.put(expense.id, expense);
  }

  Future<List<ExpenseHive>> getAllExpense() async {
    final expense = _box?.values.toList() ?? [];
    expense.sort((a, b) => a.date.compareTo(b.date));
    return expense;
  }

  Future<void> updateExpense(ExpenseHive expense) async {
    if (_box!.containsKey(expense.id)) {
      await _box?.put(expense.id, expense);
    }
  }

  Future<void> deleteExpense(String id) async {
    await _box?.delete(id);
  }

  Future<void> clear() async {
    await _box?.clear();
  }
}