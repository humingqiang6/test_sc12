// Define a structure to store point information
const Point = struct {
    x: f64,
    y: f64,
    name: []const u8 = "unnamed",
    description: []const u8 = "",
};

// Example usage of the Point structure
pub fn main() void {
    const origin = Point{ .x = 0.0, .y = 0.0, .name = "origin", .description = "The coordinate system origin" };
    const point1 = Point{ .x = 3.5, .y = 4.2, .name = "point1", .description = "An example point" };
    
    // Print the points
    std.debug.print("Point: {s} at ({d}, {d}) - {s}\n", .{ origin.name, origin.x, origin.y, origin.description });
    std.debug.print("Point: {s} at ({d}, {d}) - {s}\n", .{ point1.name, point1.x, point1.y, point1.description });
}

const std = @import("std");