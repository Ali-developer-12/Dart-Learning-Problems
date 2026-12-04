
import 'dart:io';

List<Map<String, dynamic>> students = [];

void addStudent() {
  stdout.write("Enter Student Name: ");
  String name = stdin.readLineSync()!;

  stdout.write("Enter Roll Number: ");
  int roll = int.parse(stdin.readLineSync()!);

  stdout.write("Enter Marks: ");
  double marks = double.parse(stdin.readLineSync()!);

  students.add({
    'name': name,
    'roll': roll,
    'marks': marks
  });

  print("Student Added Successfully!");
}

void viewStudents() {
  if (students.isEmpty) {
    print("No Students Found!");
  } else {
    for (var student in students) {
      print("--------------------");
      print("Name: ${student['name']}");
      print("Roll Number: ${student['roll']}");
      print("Marks: ${student['marks']}");
    }
  }
}

void searchStudent() {
  stdout.write("Enter Roll Number: ");
  int roll = int.parse(stdin.readLineSync()!);

  bool found = false;

  for (var student in students) {
    if (student['roll'] == roll) {
      print("Student Found!");
      print("Name: ${student['name']}");
      print("Marks: ${student['marks']}");
      found = true;
    }
  }

  if (!found) {
    print("Student Not Found!");
  }
}

void deleteStudent() {
  stdout.write("Enter Roll Number: ");
  int roll = int.parse(stdin.readLineSync()!);

  students.removeWhere((student) => student['roll'] == roll);

  print("Student Deleted (if found)!");
}

void calculateAverage() {
  if (students.isEmpty) {
    print("No Students Available!");
    return;
  }

  double total = 0;

  for (var student in students) {
    total += student['marks'];
  }

  double average = total / students.length;

  print("Average Marks: $average");
}

void main() {
  while (true) {
    print("\n===== STUDENT MANAGEMENT SYSTEM =====");
    print("1. Add Student");
    print("2. View Students");
    print("3. Search Student");
    print("4. Delete Student");
    print("5. Calculate Average");
    print("6. Exit");

    stdout.write("Enter Your Choice: ");
    int choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        addStudent();
        break;

      case 2:
        viewStudents();
        break;

      case 3:
        searchStudent();
        break;

      case 4:
        deleteStudent();
        break;

      case 5:
        calculateAverage();
        break;

      case 6:
        print("Thank You!");
        return;

      default:
        print("Invalid Choice!");
    }
  }
}
