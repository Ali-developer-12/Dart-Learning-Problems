//even number checker, its easy only for practice

import 'dart:io';

void isEven(int number){
    if(number/2 == 0){
        print('$number is even number.');
    }
    else{
        print('$number is odd number');
    }
}

void main(){
    stdout.write('Enter your number: ');
    int num = int.tryParse(stdin.readLineSync() ?? '') ?? 0 ;
    isEven(num);
}