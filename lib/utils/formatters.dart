/// Amount and date-ah azhaga kaata.
String formatAmount(double amount) => '₹${amount.toStringAsFixed(2)}';

String formatDate(DateTime date) {
  final d = date.day.toString().padLeft(2, '0');
  final m = date.month.toString().padLeft(2, '0');
  return '$d/$m/${date.year}';
}
