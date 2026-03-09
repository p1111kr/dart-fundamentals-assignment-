// Task 1: Number Analysis App
// Name: peter koru

// This function finds the biggest number in the list
// It starts by assuming the first number is the largest and then loops through the rest to see if any others beat it
int findMax(List<int> numbers) {
  // a counter for empty number
  if (numbers.isEmpty) {
    throw ArgumentError("Cannot find the maximum of an empty list.");
  }
  // we start with the first element as our initial max
  int max = numbers[0]; 
  
  for (int i = 1; i < numbers.length; i++) {
    if (numbers[i] > max) {
      max = numbers[i];
    }
  }
  return max;
}

// This one looks for the smallest value
// It works just like the max function but it checks if the current number is lower than our current minimum
int findMin(List<int> numbers) {
  //counter for empty
  if (numbers.isEmpty) {
    throw ArgumentError("Cannot find the minimum of an empty list.");
  }
  int min = numbers[0];
  
  for (int n in numbers) {
    if (n < min) {
      min = n;
    }
  }
  return min;
}

// Here we calculate the total of all numbers added together
// I'm using an accumulator variable (sum) that builds up as the loop runs through every item
int calculateSum(List<int> numbers) {
  int sum = 0;
  
  for (int num in numbers) {
    sum += num; // This is the accumulator pattern
  }
  return sum;
}

// This handles the math for the average
// Instead of doing the addition agin and again it just calls calculateSum() and divides that by the number of items
double calculateAverage(List<int> numbers) {
  if (numbers.isEmpty) {
    throw ArgumentError("Cannot calculate average of an empty list.");
  }
  
  // as mentioned call calculateSum() here, then divide it
  int total = calculateSum(numbers); 
  return total / numbers.length;
}
void main() {
  // Declaring a list with at least eight values, including negatives as instructed
  final numbers = <int>[34, -7, 89, 12, -45, 67, 3, 100, -2, 55];
  //we use a try-catch to handle the argumenterrors safety
 try {
  // Calling each function and storing the results in clear variables
  int maxResult = findMax(numbers);
  int minResult = findMin(numbers);
  int sumResult = calculateSum(numbers);
  double avgResult = calculateAverage(numbers);

  // Printing the final report with formatted strings
  print('Number Analysis Results');
  print('=======================');
  print('List of Numbers: $numbers');
  print('Highest Number:  $maxResult');
  print('Lowest Number:   $minResult');
  print('Total Sum:       $sumResult');
  // Formatting to 2 decimal places so it looks clean for the user
  print('Average Value:   ${avgResult.toStringAsFixed(2)}');
  print('=======================');
  }
  //if any function gives an argumenterror it will end up here resulting the message we provided
 catch (e) {
  print('Error: ${e.toString()}');
}
}