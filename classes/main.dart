class Car {
  String brand;
  int year;
  Car(this.brand, this.year);
  void showDetails() {
    print('$brand - $year');
  }
}
void main() {
  Car car = Car('Toyota', 2022);
  car.showDetails();
}