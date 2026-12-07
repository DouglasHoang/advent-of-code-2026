const std = @import("std");
const Io = std.Io;

const day_1 = @import("day_1");

const Count = struct { number: u32, count: u32 };

pub fn main(init: std.process.Init) !void {
    const allocator = std.heap.page_allocator;
    const io = init.io;
    var hashmap: std.AutoHashMap(u32, u32) = .init(allocator);
    defer hashmap.deinit();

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
        const number = try std.fmt.parseInt(u32, line, 10);
        if (hashmap.contains(number)) {
            const count = hashmap.get(number) orelse unreachable;
            const val = count + 1;
            try hashmap.put(number, val);
        } else {
            try hashmap.put(number, 1);
        }
    }

    var iterator = hashmap.iterator();

    var list: std.ArrayList(Count) = .empty;
    defer list.deinit(allocator);

    while (iterator.next()) |entry| {
        try list.append(allocator, .{
            .number = entry.key_ptr.*,
            .count = entry.value_ptr.*,
        });
    }

    // worse case sorting algorithm
    var i: u32 = 0;
    var items = list.items;
    while (i < items.len - 1) : (i += 1) {
        var j: u32 = i + 1;
        while (j < items.len) : (j += 1) {
            if (items[i].count < items[j].count) {
                const copy: Count = .{ .number = items[i].number, .count = items[i].count };
                items[i] = items[j];
                items[j] = copy;
            }
        }
    }

    std.debug.print(
        "most {}\n",
        .{items[0].number * items[1].number * items[2].number},
    );
    std.debug.print("least {}\n", .{items[items.len - 1].number * items[items.len - 2].number * items[items.len - 3].number});
}
