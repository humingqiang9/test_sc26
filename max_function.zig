const std = @import("std");

pub fn max(a: i32, b: i32) i32 {
    return if (a > b) a else b;
}

// Example usage
pub fn main() void {
    const result = max(5, 3);
    std.debug.print("Max of 5 and 3 is: {}\n", .{result});
}