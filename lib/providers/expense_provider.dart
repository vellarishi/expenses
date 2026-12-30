
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/expense.dart';
import '../services/firestore_service.dart';

class ExpenseProvider extends ChangeNotifier {
  final List<Expense> _expenses = [];

  final FirestoreService _firestoreService = FirestoreService();

  StreamSubscription<List<Expense>>? _expenseSubscription;

  List<Expense> get expenses => List.unmodifiable(_expenses);

  double get totalExpense {
    return _expenses.fold(
      0,
      (sum, expense) => sum + expense.amount,
    );
  }

  ExpenseProvider() {
    FirebaseAuth.instance.authStateChanges().listen((user) {
      _expenseSubscription?.cancel();
      _expenses.clear();

      if (user != null) {
        _expenseSubscription =
            _firestoreService.getExpenses(user.uid).listen(
          (expenses) {
            _expenses
              ..clear()
              ..addAll(expenses);

            notifyListeners();
          },
          onError: (error) {
            debugPrint('Firestore error: $error');
          },
        );
      }

      notifyListeners();
    });
  }

  Future<void> addExpense(Expense expense) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception('Please login first');
    }

    await _firestoreService.addExpense(user.uid, expense);
  }

  Future<void> updateExpense(Expense updatedExpense) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception('Please login first');
    }

    await _firestoreService.updateExpense(
      user.uid,
      updatedExpense,
    );
  }

  Future<void> deleteExpense(String id) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception('Please login first');
    }

    await _firestoreService.deleteExpense(user.uid, id);
  }

  Map<String, double> get categoryTotals {
    final Map<String, double> totals = {};

    for (final expense in _expenses) {
      totals.update(
        expense.category,
        (value) => value + expense.amount,
        ifAbsent: () => expense.amount,
      );
    }

    return totals;
  }

  @override
  void dispose() {
    _expenseSubscription?.cancel();
    super.dispose();
  }
}
