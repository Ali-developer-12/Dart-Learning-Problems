// Lists and Sets in Dart
// A List stores many values in one variable, in order.

void main() {
  // Creating a list of names
  List<String> students = ['Ali', 'Ahmed', 'Fatima', 'Usman'];
  print(students);

  // Accessing items by index (index starts from 0)
  print(students[0]); // Ali
  print(students[2]); // Fatima

  // Adding a new item at the end
  students.add('Ayesha');
  print(students);

  // Removing an item
  students.remove('Usman');
  print(students);

  // Length of the list
  print('Total students: ${students.length}');

  // Checking if an item exists
  print(students.contains('Ahmed')); // true

  // Loop through the list
  for (String name in students) {
    print('Student: $name');
  }

  // A Set does not allow duplicate values
  Set<int> numbers = {1, 2, 2, 3, 3, 4};
  print(numbers); // {1, 2, 3, 4} duplicates removed

  numbers.add(5);
  numbers.add(5); // will not add again
  print(numbers);
}
