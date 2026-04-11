const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    try std.Io.File.stdout().writeStreamingAll(init.io, "Merhaba denizciler, yelken açıyoruz!\n");
}
