// Zig error handling with union enums
const std = @import("std");

// Define a custom error set
const MyError = error{
    FileNotFound,
    PermissionDenied,
    OutOfMemory,
};

// Define a union type for result
const Result = union(enum) {
    value: i32,
    error: MyError,
};

// Another example with a more complex result
const ParseResult = union(enum) {
    integer: i32,
    float_val: f64,
    error: MyError,
};

// Function that returns a union result
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .error = MyError.OutOfMemory }; // Using a different error for demo
    }
    return Result{ .value = a / b };
}

// Function that returns a more complex union result
fn parseNumber(str: []const u8) ParseResult {
    // Try to parse as integer first
    const trimmed = std.mem.trim(u8, str, " \t\n\r");
    
    if (std.mem.indexOf(u8, trimmed, ".")) |_| {
        // Contains decimal point, try parsing as float
        const float_result = std.fmt.parseFloat(f64, trimmed) catch {
            return ParseResult{ .error = MyError.OutOfMemory };
        };
        return ParseResult{ .float_val = float_result };
    } else {
        // Try parsing as integer
        const int_result = std.fmt.parseInt(i32, trimmed, 10) catch {
            return ParseResult{ .error = MyError.OutOfMemory };
        };
        return ParseResult{ .integer = int_result };
    }
}

// Function to demonstrate error handling with switch
fn handleDivision(a: i32, b: i32) void {
    const result = divide(a, b);
    
    switch (result) {
        .value => |val| std.debug.print("Result: {}\n", .{val}),
        .error => |err| {
            std.debug.print("Error occurred: {}\n", .{err});
        },
    }
}

// Function to demonstrate handling the complex union
fn handleParse(str: []const u8) void {
    const result = parseNumber(str);
    
    switch (result) {
        .integer => |val| std.debug.print("Parsed integer: {}\n", .{val}),
        .float_val => |val| std.debug.print("Parsed float: {d}\n", .{val}),
        .error => |err| std.debug.print("Parse error: {}\n", .{err}),
    }
}

// Demonstrating error union syntax (a more common Zig pattern)
fn readFile(filename: []const u8) ![]u8 {
    const file = std.fs.cwd().openFile(filename, .{}) catch {
        return MyError.FileNotFound;
    };
    defer file.close();
    
    const content = file.readToEndAlloc(std.heap.page_allocator, 1024 * 1024) catch {
        return MyError.OutOfMemory;
    };
    
    return content;
}

// Using error union with try and catch
fn processFile(filename: []const u8) void {
    const content = readFile(filename) catch |err| {
        std.debug.print("Failed to read file: {}\n", .{err});
        return;
    };
    
    std.debug.print("File content length: {}\n", .{content.len});
    // Don't forget to free the memory
    std.heap.page_allocator.free(content);
}

// Main function to demonstrate all examples
pub fn main() !void {
    std.debug.print("Zig Error Handling with Union Enums\n", .{});
    std.debug.print("====================================\n", .{});
    
    // Example 1: Basic union result
    std.debug.print("\n1. Basic division example:\n", .{});
    handleDivision(10, 2);  // Should print: Result: 5
    handleDivision(10, 0);  // Should print: Error occurred: OutOfMemory
    
    // Example 2: Parsing with union
    std.debug.print("\n2. Parsing examples:\n", .{});
    handleParse("42");      // Should print: Parsed integer: 42
    handleParse("3.14");    // Should print: Parsed float: 3.140000
    handleParse("invalid"); // Should print: Parse error: OutOfMemory
    
    // Example 3: Error union with try and catch
    std.debug.print("\n3. File reading example (will show error):\n", .{});
    processFile("nonexistent.txt"); // Will print error message
    
    // Example 4: Demonstrating error propagation
    std.debug.print("\n4. Error propagation example:\n", .{});
    const result = performCalculation() catch |err| {
        std.debug.print("Caught error in main: {}\n", .{err});
        return;
    };
    std.debug.print("Calculation result: {}\n", .{result});
}

// Helper function to demonstrate error propagation
fn performCalculation() MyError!i32 {
    const val1 = try safeDivide(20, 4);
    const val2 = try safeDivide(val1, 2);
    return val2;
}

// Function that returns an error union
fn safeDivide(a: i32, b: i32) MyError!i32 {
    if (b == 0) {
        return MyError.OutOfMemory; // In a real scenario, you might define a DivisionByZero error
    }
    return a / b;
}