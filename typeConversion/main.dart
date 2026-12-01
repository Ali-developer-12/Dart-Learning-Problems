void main() {
  int quantity = int.parse('6');
  double price = double.parse('45.5');
  double total = quantity * price;
  print('Quantity: $quantity');
  print('Total: $total');
  print('Total as text: ${total.toString()}');
}