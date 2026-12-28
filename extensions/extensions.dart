// Extensions in Dart
// Step 1: An extension adds methods to a type without changing that type.
// Here we add new methods to String without modifying the String class.

extension StringExtensions on String {
  // Step 2: Add a method that repeats the text.
  String repeated(int times) {
    return this * times;
  }

  // Step 2: Add a getter property to check if the text is blank.
  bool get isBlank => trim().isEmpty;

  // Step 2: Add a method that shows the text in upper case.
  String shout() {
    return toUpperCase();
  }
}

// Step 3: Extensions can also be added to int.
extension IntExtensions on int {
  // Step 3: Add a method that doubles the number.
  int doubled() {
    return this * 2;
  }

  // Step 3: Add a getter property to check if the number is even.
  bool get isEvenNumber => this % 2 == 0;
}

void main() {
  // Step 4: Use the String extension methods like normal methods.
  String word = 'Dart';
  print(word.repeated(3));
  print(word.shout());
  print('Is blank? ${word.isBlank}');

  String emptyWord = '   ';
  print('Is blank? ${emptyWord.isBlank}');

  // Step 4: Use the int extension methods like normal methods.
  int number = 5;
  print(number.doubled());
  print('Is even? ${number.isEvenNumber}');
}
