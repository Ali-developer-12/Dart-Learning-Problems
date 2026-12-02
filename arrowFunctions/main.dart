// int square(int n)=> n*n;

// void main(){
//     print(square(4));
// }

void main() {
  List<String> names = ['ali', 'sara', 'ahmed'];
  names.forEach((name) => print(name.toUpperCase()));

  int multiplier = 3;
  int triple(int value) => value * multiplier;
  print(triple(7));
}