// Enums in Dart
// Step 1: Create an enum to represent a fixed set of values.
// Here TrafficLight can only be red, yellow or green.
enum TrafficLight {
  red,
  yellow,
  green;

  // Step 3: Add a property to the enum.
  String get message {
    switch (this) {
      case TrafficLight.red:
        return 'Stop';
      case TrafficLight.yellow:
        return 'Get ready';
      case TrafficLight.green:
        return 'Go';
    }
  }

  // Step 3: Add a getter property to check a condition.
  bool get isGo => this == TrafficLight.green;

  // Step 3: Add a method to the enum.
  String describe() {
    return 'TrafficLight is $name - $message';
  }
}

void main() {
  // Step 1: Print all enum values.
  print(TrafficLight.values);

  // Step 1: Loop through every value and use the enum method.
  for (final light in TrafficLight.values) {
    print(light.describe());
  }

  // Step 2: Use the enum value in a switch statement.
  TrafficLight current = TrafficLight.green;

  switch (current) {
    case TrafficLight.red:
      print('Red light: stop the car.');
      break;
    case TrafficLight.yellow:
      print('Yellow light: slow down.');
      break;
    case TrafficLight.green:
      print('Green light: go ahead.');
      break;
  }

  // Step 3: Use the enum property and method.
  print(current.message);
  print('Can go? ${current.isGo}');
}
