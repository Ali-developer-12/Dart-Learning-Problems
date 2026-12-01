import 'dart:io';
void main() {
  stdout.write('Enter your name: ');
  String name = stdin.readLineSync() ?? '';
  stdout.write('Enter your age: ');
  int age = int.tryParse(stdin.readLineSync() ?? '') ?? 9 ;
  print('Hello $name, age $age');
}

