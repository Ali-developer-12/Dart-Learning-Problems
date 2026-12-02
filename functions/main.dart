int add(int a, int b) {
  return a + b;
}
void greet(String name) {
  print('Hello $name');
}
double area(double width, double height) {
  return width * height;
}
void main() {
  print(add(4, 5));
  greet('Ali');
  print(area(15.4, 20.8));
}