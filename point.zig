const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерация случайного имени файла
    var prng = std.rand.DefaultPrng.init(blk: {
        var seed: u64 = undefined;
        try std.posix.clock_gettime(.realtime, &seed);
        break :blk seed;
    });
    const rand = prng.random();
    
    var file_name_buffer: [16]u8 = undefined;
    const alphabet = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (&file_name_buffer) |*byte| {
        byte.* = alphabet[rand.uintAtMost(usize, alphabet.len - 1)];
    }
    
    const file_name = try std.fmt.allocPrint(std.heap.page_allocator, "{s}.dat", .{file_name_buffer[0..]});
    defer std.heap.page_allocator.free(file_name);
    
    const file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Точка {{x={}, y={}}} сохранена в файл {}\n", .{ point.x, point.y, file_name });
}