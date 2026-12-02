//square of each list's number and filter only even
void even(int square){
    if(square/2 == 0){
        print('its $square');
    }
}

void main(){
    List<int> numbers = [2, 5, 6, 22, 59, 34];

    numbers.forEach((number) => even(number*number));

}