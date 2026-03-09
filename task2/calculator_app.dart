// Task 2: Async Calculator App
// Name: _________________
class Calculator {
  final String name;

  Calculator(this.name);

  //Basic Math Operations Synchronous
  //Simple arrow function for addition
  double add(double a, double b) => a + b;

  //Subtracting b from a
  double subtract(double a, double b) {
    return a - b;
  }
//Basic multiplication
  double multiply(double a, double b) {
    return a * b;
  }

 //Division with a safety check to prevent crashing when divided by zero
  double divide(double a, double b) {
    if (b == 0) {
      // We throw an error here when we try to divide by zero
      throw ArgumentError('Cannot divide by zero.');
    }
    return a / b; 
  }

  //This is like the brain of the async part It picks the right math function 
  //and then waits a bit to simulate a server delay
  Future<double> computeAsync(double a, double b, String op) async {
    double result;

    //Figuring out which operation the user asked for
    switch (op.toLowerCase()) {
      case 'add':
        result = add(a, b);
        break;
      case 'subtract':
        result = subtract(a, b);
        break;
      case 'multiply':
        result = multiply(a, b);
        break;
      case 'divide':
        result = divide(a, b);
        break;
      default:
        //If the user types something weird or unrelated to the calculater app
        //likepotato we stop here
        throw ArgumentError('Unknown operation: $op');
    }

    //Pretend we are fetching this result from a remote server so we make 1.5s delay
    await Future.delayed(Duration(seconds: 1, milliseconds: 500));
    return result;
  }

  //This helper method handles the "awaiting" and the printing so thatour main 
  //function stays clean and readable
  Future<void> displayResult(double a, double b, String op) async {
    try {
      // Wait for the simulated server to give us the answer
      final result = await computeAsync(a, b, op);
      
      //Print the result in a nice clear format
      print('$op($a, $b) = $result');
    } catch (e) {
      //If something goes wrong like divide by zero we catch it here
      //so the whole program doesn't become error
      print('Error: ${e.toString().replaceFirst("Invalid argument(s): ", "")}');
    }
  }
}

//from here it is our entry point for the program
Future<void> main() async {
//Setingup our calculator instance
  final calc = Calculator('MyCalculator');
  print('--- ${calc.name} ---');

  //Running a series of tests one after another takeing each one 
  //1.5 seconds to show up
  await calc.displayResult(10.0, 4.0, 'add');
  await calc.displayResult(10.0, 4.0, 'subtract');
  await calc.displayResult(10.0, 4.0, 'multiply');
  await calc.displayResult(10.0, 4.0, 'divide');
  await calc.displayResult(15.0, 3.0, 'divide');
  
  // here we Check if our error handling actually works for zero
  await calc.displayResult(10.0, 0.0, 'divide');

  print('All calculations complete.');
}