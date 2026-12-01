import 'dart:io';
void main(){
    stdout.write("Enter your name: ");
    String name = stdin.readLineSync() ?? 'Ali';
    stdout.write("Enter your age: ");
    int age = int.tryParse(stdin.readLineSync() ?? '') ?? 1;
    stdout.write("Enter your class like (CIT3rd, ET1st): ");
    String clas = stdin.readLineSync() ?? "CIT 3rd";
    print('I am $name. My age is $age. I am learning in $clas.');
}