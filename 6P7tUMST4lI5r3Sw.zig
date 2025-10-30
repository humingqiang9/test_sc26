// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Пример точки с конкретными значениями
const my_point = Point{
    .x = 10.5,
    .y = 20.8,
};

const std = @import("std");