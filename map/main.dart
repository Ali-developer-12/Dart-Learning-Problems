void main() {
  Map<String, dynamic> product = {
    'name': 'Paint Bucket',
    'price': 1200.0,
    'quantity': 5,
  };
  print(product['name']);
  print('Stock value: ${product['price'] * product['quantity']}');
}