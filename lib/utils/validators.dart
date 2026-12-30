/// Form validation rules. Error irundha message return pannum, illana null.
class Validators {
  static String? title(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a title';
    }
    if (value.trim().length < 2) {
      return 'Title must be at least 2 characters';
    }
    return null;
  }

  static String? amount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter an amount';
    }
    final number = double.tryParse(value.trim());
    if (number == null) {
      return 'Enter a valid number';
    }
    if (number <= 0) {
      return 'Amount must be greater than 0';
    }
    return null;
  }
}
