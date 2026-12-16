// Inheritance in Dart
//
// Inheritance lets a child class reuse and extend a parent class.
// The child class gets the parent's fields and methods,
// and can also add its own or override the parent's methods.

// Parent class (superclass)
class Animal {
  // Field belonging to the parent class
  String name;

  // Parent constructor
  Animal(this.name);

  // Method that the child class can override
  void makeSound() {
    print('$name makes a sound.');
  }
}

// Child class (subclass) extending the parent class
class Dog extends Animal {
  // Extra field that only Dog has
  String breed;

  // Child constructor.
  // super(name) calls the parent (Animal) constructor
  // to initialise the inherited 'name' field.
  Dog(String name, this.breed) : super(name);

  // @override tells Dart (and the reader) that this method
  // replaces the parent's makeSound() method.
  @override
  void makeSound() {
    print('$name the $breed barks: Woof woof!');
  }

  // A method that only exists on Dog, not on Animal
  void wagTail() {
    print('$name is wagging its tail happily.');
  }
}

void main() {
  // Create a plain Animal and call the parent method
  Animal genericAnimal = Animal('Generic animal');
  genericAnimal.makeSound();

  // Create a Dog. It inherits 'name' from Animal
  // and adds its own 'breed' field.
  Dog dog = Dog('Buddy', 'Labrador');
  dog.makeSound(); // Uses the overridden method
  dog.wagTail(); // Uses the Dog-only method

  print('Dog name (inherited field): ${dog.name}');
  print('Dog breed (child field): ${dog.breed}');
}
