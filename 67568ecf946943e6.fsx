// F# Program to Process a List of Numbers
// Random filename generated for this program

open System

// Define a list of numbers
let numbers = [12; 45; 3; 78; 23; 91; 4; 67; 34; 82; 15; 56; 7; 89; 52]

printfn "Processing list of numbers: %A" numbers

// Function to filter even numbers
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
printfn "Even numbers: %A" evenNumbers

// Function to filter odd numbers
let oddNumbers = List.filter (fun x -> x % 2 <> 0) numbers
printfn "Odd numbers: %A" oddNumbers

// Function to square each number
let squaredNumbers = List.map (fun x -> x * x) numbers
printfn "Squared numbers: %A" squaredNumbers

// Function to cube each number
let cubedNumbers = List.map (fun x -> x * x * x) numbers
printfn "Cubed numbers: %A" cubedNumbers

// Function to calculate the sum of all numbers
let sum = List.sum numbers
printfn "Sum of all numbers: %d" sum

// Function to calculate the product of all numbers (be careful with large numbers)
let product = List.fold (*) 1 numbers
printfn "Product of all numbers: %d" product

// Function to calculate the sum of positive numbers only
let positiveNumbers = List.filter (fun x -> x > 0) numbers
let positiveSum = List.sum positiveNumbers
printfn "Sum of positive numbers: %d" positiveSum

// Function to find the maximum and minimum values
let maxValue = List.max numbers
let minValue = List.min numbers
printfn "Maximum value: %d" maxValue
printfn "Minimum value: %d" minValue

// Function to calculate the average
let average = List.average (List.map float numbers)
printfn "Average: %.2f" average

// Function to sort the numbers in ascending order
let sortedNumbers = List.sort numbers
printfn "Numbers in ascending order: %A" sortedNumbers

// Function to sort the numbers in descending order
let reverseSortedNumbers = List.sortDescending numbers
printfn "Numbers in descending order: %A" reverseSortedNumbers

// Function to get the first N numbers
let firstFive = List.take 5 numbers
printfn "First five numbers: %A" firstFive

// Function to get numbers greater than a specific value
let numbersGreaterThan50 = List.filter (fun x -> x > 50) numbers
printfn "Numbers greater than 50: %A" numbersGreaterThan50

// Function to check if any number is negative (though in this example all are positive)
let hasNegative = List.exists (fun x -> x < 0) numbers
printfn "Contains negative numbers: %b" hasNegative

// Function to double each number
let doubledNumbers = List.map (fun x -> x * 2) numbers
printfn "Numbers doubled: %A" doubledNumbers

printfn "Processing complete!"