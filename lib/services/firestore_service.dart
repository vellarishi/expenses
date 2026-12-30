
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/expense.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Add Expense
  Future<void> addExpense(String userId, Expense expense) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('expenses')
        .doc(expense.id)
        .set({
      'id': expense.id,
      'title': expense.title,
      'amount': expense.amount,
      'category': expense.category,
      'date': Timestamp.fromDate(expense.date),
      'description': expense.description,
    });
  }

  // Get Expenses
  Stream<List<Expense>> getExpenses(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('expenses')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();

        return Expense(
          id: doc.id,
          title: data['title'] ?? '',
          amount: (data['amount'] as num).toDouble(),
          category: data['category'] ?? 'Other',
          date: (data['date'] as Timestamp).toDate(),
          description: data['description'],
        );
      }).toList();
    });
  }

  // Update Expense
  Future<void> updateExpense(String userId, Expense expense) async {
    final expenseRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('expenses')
        .doc(expense.id);

    await expenseRef.set({
      'id': expense.id,
      'title': expense.title,
      'amount': expense.amount,
      'category': expense.category,
      'date': Timestamp.fromDate(expense.date),
      'description': expense.description,
    }, SetOptions(merge: true));
  }

  // Delete Expense
  Future<void> deleteExpense(String userId, String expenseId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('expenses')
        .doc(expenseId)
        .delete();
  }
}
