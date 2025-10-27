// F# Program to Process a List of Numbers

// Define a list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; -5; -3; 15; 20; 25]

// Function to filter even numbers
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers

// Function to square each number
let squaredNumbers = List.map (fun x -> x * x) numbers

// Function to calculate the sum of all numbers
let sum = List.sum numbers

// Function to calculate the sum of positive numbers only
let positiveNumbers = List.filter (fun x -> x > 0) numbers
let positiveSum = List.sum positiveNumbers

// Function to find the maximum and minimum values
let maxValue = List.max numbers
let minValue = List.min numbers

// Function to calculate the average
let average = List.average (List.map float numbers)

// Display results
printfn "Original list: %A" numbers
printfn "Even numbers: %A" evenNumbers
printfn "Squared numbers: %A" squaredNumbers
printfn "Sum of all numbers: %d" sum
printfn "Positive numbers: %A" positiveNumbers
printfn "Sum of positive numbers: %d" positiveSum
printfn "Maximum value: %d" maxValue
printfn "Minimum value: %d" minValue
printfn "Average: %.2f" average

// Function to process the list with a custom operation
let processWithMultiplier multiplier = 
    List.map (fun x -> x * multiplier) numbers

let multipliedBy3 = processWithMultiplier 3
printfn "Numbers multiplied by 3: %A" multipliedBy3

// Function to get numbers within a range
let numbersInRange minVal maxVal = 
    List.filter (fun x -> x >= minVal && x <= maxVal) numbers

let numbersBetween5And15 = numbersInRange 5 15
printfn "Numbers between 5 and 15: %A" numbersBetween5And15