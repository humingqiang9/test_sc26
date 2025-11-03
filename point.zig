const std = @import("std");
const print = std.debug.print;
const fs = std.fs;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const myPoint = Point{ .x = 3.14, .y = 2.71 };
    
    // Выводим информацию о точке
    myPoint.display();
    
    // Генерируем случайное имя файла
    const seed = @as(u64, @intFromPtr(&myPoint));
    var prng = std.Random.DefaultPrng.init(seed);
    var rng = prng.random();
    
    // Создаем имя файла в формате point_XXXXXX.zig где X - случайные цифры
    var filename_buffer: [32]u8 = undefined;
    const filename = try std.fmt.bufPrint(&filename_buffer, "point_{}.zig", .{rng.int(u32)});
    
    // Открываем файл для записи
    const file = try fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll("Point coordinates:\n");
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "x: {d}\n", .{myPoint.x}));
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "y: {d}\n", .{myPoint.y}));
    
    print("Point data saved to file: {s}\n", .{filename});
}