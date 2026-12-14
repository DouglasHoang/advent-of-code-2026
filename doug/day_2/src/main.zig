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

    var rCount: usize = 0;
    var oCount: usize = 0;
    var yCount: usize = 0;
    var gCount: usize = 0;
    var bCount: usize = 0;
    var vCount: usize = 0;

    while (try reader.takeDelimiter('\n')) |line| {
        for (line) |character| {
            //try list.append(allocator, character);

            if (character == 'r') {
                rCount += 1;
            } else if (character == 'o') {
                oCount += 1;
            } else if (character == 'y') {
                yCount += 1;
            } else if (character == 'g') {
                gCount += 1;
            } else if (character == 'b') {
                bCount += 1;
            } else if (character == 'v') {
                vCount += 1;
            }
        }
    }

    var x: usize = 0;
    while (x < rCount) {
        try list.append(allocator, 'r');
        x += 1;
    }

    x = 0;
    while (x < vCount) {
        try list.append(allocator, 'v');
        x += 1;
    }

    x = 0;
    while (x < bCount) {
        try list.append(allocator, 'b');
        x += 1;
    }

    x = 0;
    while (x < gCount) {
        try list.append(allocator, 'g');
        x += 1;
    }

    x = 0;
    while (x < yCount) {
        try list.append(allocator, 'y');
        x += 1;
    }

    x = 0;
    while (x < oCount) {
        try list.append(allocator, 'o');
        x += 1;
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
