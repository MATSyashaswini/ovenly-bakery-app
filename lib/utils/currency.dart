class Currency {
  static String inr(double value) {
    return "₹${value.toStringAsFixed(2)}";
  }
}