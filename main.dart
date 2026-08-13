import 'dart:io';

void main() {
  stdout.write('Enter your name: '); // for entering the users name
  String? name = stdin.readLineSync();
    if (name == null) { // if empty the user will need to input their name again
    print('Please enter a name');
    return;
  }
  stdout.write('Enter your age: ');// for entering the users age
  String? age = stdin.readLineSync();
    if (age == null) { // if the age is empty it will loop until the user enter their age(number)
    print('Please enter a age');
    return;
  }
  //below is the input for all of the quiz score
  stdout.write('Enter the 1st quiz score: ');
  String? num1 = stdin.readLineSync();

  stdout.write('Enter the 2nd quiz score: ');
  String? num2 = stdin.readLineSync();

  stdout.write('Enter the 3nd quiz score: ');
  String? num3 = stdin.readLineSync();
  // validation if the quiz are empty
  if (num1 == null || num2 == null || num3 == null) {
    print('Missing input.');
    return;
  }
  //for double since average have decimal
  double? a = double.tryParse(num1);
  double? b = double.tryParse(num2);
  double? c = double.tryParse(num3);
  // checker if the value of it is empty
  if (a == null || b == null || c == null) {
    print('Please enter valid numbers.');
    return;
  }
  // for getting the average
  double ave = (a + b + c) / 3;
  // for printing
  if (ave >= 75) {
    print("");
    print('Student Name: = $name');
    print("");
    print('age = $age');
    print('quiz 1: = $num1');
    print('quiz 2: = $num2');
    print('quiz 3: = $num3');
    print("");
    print('average: = $ave');
    print("");
    print('Status: Passed');
    print("Remark: CONGRATSULATION!! YOU HAVE PASSED");
  }
    else {
      ave >= 74;
      print("");
      print('Student name: = $name');
      print("");
      print('age: = $age');
      print('quiz 1: = $num1');
      print('quiz 2: = $num2');
      print('quiz 3: = $num3');
      print("");
      print('average: = $ave');
      print("");
      print('Status: Failed');
      print("Remark: KEEP IT UP TO THE NEXT TIME");
    }
}
