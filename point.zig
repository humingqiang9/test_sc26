const std = @import("std");
const Point = struct {
    x: f64,
    y: f64,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерация случайного имени файла
    var buf: [16]u8 = undefined;
    const random_name = try std.fmt.bufPrint(&buf, "point_{d}.dat", .[std.time.milliTimestamp()]);
    
    var file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Сохранение структуры в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Точка ({d}, {d}) сохранена в файл {}\n", .{ point.x, point.y, random_name });
}