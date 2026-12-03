void showProfile({
  required String name,
  required int age,
  String country = 'Pakistan',
}) {
  print('$name is $age years old from $country');
}
void main() {
  showProfile(name: 'Sara', age: 22);
}