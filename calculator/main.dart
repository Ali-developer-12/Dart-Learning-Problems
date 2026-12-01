import 'dart:io';

void main(){
    stdout.write("Enter number 1: ");
    int num1 = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    stdout.write("Enter number 2: ");
    int num2 = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    stdout.write("+, -, *, / what you need: ");
    String oper = stdin.readLineSync() ?? '+';

    switch(oper){
        case '+':
        {
            print('Sum = ${num1+num2}');
        }
        case '-':
        {
            print('Sub = ${num1-num2}');
        }
        case '/':
        {
            print('Division = ${num1/num2}');
        }
        case '*':
        {
            print('Multiplication = ${num1*num2}');
        }
    }
}