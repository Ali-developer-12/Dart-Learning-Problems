// Generics in Dart
// Generics let us write code that works with any type, safely.
// The <T> means "a type T that will be decided later".

// A generic class: Box can hold a value of any type.
class Box<T> {
  // The value stored in the box. Its type is T.
  T value;

  // Constructor: pass in the value to store.
  Box(this.value);

  // Return the stored value.
  T getValue() {
    return value;
  }
}

// A generic function: it can return the first item of any list.
// <T> before the return type means the function works for any type T.
T firstItem<T>(List<T> items) {
  // Return the item at index 0.
  return items[0];
}

void main() {
  // Example 1: a Box holding an int.
  Box<int> intBox = Box<int>(42);
  print('Int box value: ${intBox.getValue()}');

  // Example 2: a Box holding a String.
  Box<String> stringBox = Box<String>('Hello Dart');
  print('String box value: ${stringBox.getValue()}');

  // Example 3: firstItem works with a List<int>.
  List<int> numbers = [10, 20, 30];
  print('First number: ${firstItem(numbers)}');

  // Example 4: firstItem also works with a List<String>.
  List<String> words = ['apple', 'banana', 'cherry'];
  print('First word: ${firstItem(words)}');
}
