const std = @import("std");
const Io = std.Io;

pub fn main(init: std.process.Init) !void {
    const allocator = std.heap.page_allocator;
    const io = init.io;
    var list: std.ArrayList(u8) = .empty;
    defer list.deinit(allocator);

    const cwd = std.Io.Dir.cwd();

    const contents = try cwd.readFileAlloc(
        io,
        "input.txt",
        allocator,
        .limited(1024 * 1024),
    );
    defer allocator.free(contents);

    var reader = Io.Reader.fixed(contents);

    while (try reader.takeDelimiter('\n')) |line| {
        for (line) |character| {
            try list.append(allocator, character);
        }
    }

    var i: usize = 0;
    var total: usize = 0;
    var currLetter: u8 = 'r';

    if (list.items[0] == 'r') {
        i = 6;
    }
    while (true) {
        if (list.items.len == 0) {
            //total = i;
            break;
        }

        if (list.items[0] == currLetter) {
            std.debug.print("idx: {} char: {c}\n", .{ i, list.items[0] });
            _ = list.orderedRemove(0);
            total = i;
        }

        if (currLetter == 'r') {
            currLetter = 'o';
        } else if (currLetter == 'o') {
            currLetter = 'y';
        } else if (currLetter == 'y') {
            currLetter = 'g';
        } else if (currLetter == 'g') {
            currLetter = 'b';
        } else if (currLetter == 'b') {
            currLetter = 'v';
        } else if (currLetter == 'v') {
            currLetter = 'r';
        }

        i += 1;
    }

    std.debug.print(
        "answer {}\n",
        .{total},
    );
}
