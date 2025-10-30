// Zig error handling using union enums

// Define a custom error set
const MyError = error{
    FileNotFound,
    PermissionDenied,
    InvalidInput,
    OutOfMemory,
};

// Define a union enum for result type
const Result = union(enum) {
    value: i32,
    err: MyError,
};

// Function that may return an error
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .err = MyError.InvalidInput };
    }
    return Result{ .value = a / b };
}

// Another function that returns our custom result
fn processNumber(x: i32) Result {
    if (x < 0) {
        return Result{ .err = MyError.InvalidInput };
    }
    
    if (x > 1000) {
        return Result{ .err = MyError.OutOfMemory }; // Using this error for demonstration
    }
    
    return Result{ .value = x * 2 };
}

pub fn main() void {
    // Test division
    const result1 = divide(10, 2);
    switch (result1) {
        .value => |val| std.debug.print("10 / 2 = {}\n", .{val}),
        .err => |err| std.debug.print("Error in division: {}\n", .{@errorName(err)}),
    }
    
    const result2 = divide(10, 0);
    switch (result2) {
        .value => |val| std.debug.print("Result: {}\n", .{val}),
        .err => |err| std.debug.print("Error in division: {}\n", .{@errorName(err)}),
    }
    
    // Test processing numbers
    const result3 = processNumber(50);
    switch (result3) {
        .value => |val| std.debug.print("Process 50: {}\n", .{val}),
        .err => |err| std.debug.print("Error processing 50: {}\n", .{@errorName(err)}),
    }
    
    const result4 = processNumber(-5);
    switch (result4) {
        .value => |val| std.debug.print("Process -5: {}\n", .{val}),
        .err => |err| std.debug.print("Error processing -5: {}\n", .{@errorName(err)}),
    }
    
    const result5 = processNumber(1500);
    switch (result5) {
        .value => |val| std.debug.print("Process 1500: {}\n", .{val}),
        .err => |err| std.debug.print("Error processing 1500: {}\n", .{@errorName(err)}),
    }
}

const std = @import("std");