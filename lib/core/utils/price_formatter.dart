String formatPrice(int price) {
  return '\$${price.toStringAsFixed(0)}.00';
}

int parsePrice(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.round();
  return 0;
}
