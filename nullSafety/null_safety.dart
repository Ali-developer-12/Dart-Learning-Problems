// Null Safety in Dart
// Null means "no value". Dart protects us from null errors.

void main() {
  // ? means this variable can be null
  String? name;
  print(name); // null

  name = 'Ali';
  print(name); // Ali

  // ?? means: if the value is null, use the other value
  String? city;
  print(city ?? 'City not set'); // City not set

  city = 'Lahore';
  print(city ?? 'City not set'); // Lahore

  // ?. means: call only if the value is not null
  String? message;
  print(message?.length); // null, no error

  message = 'Hello Dart';
  print(message?.length); // 10

  // ! means: I am sure the value is not null
  String? country = 'Pakistan';
  print(country!.length); // 8

  // late means: value will be given later, before use
  late String language;
  language = 'Dart';
  print(language);
}
