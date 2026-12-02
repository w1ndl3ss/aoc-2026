package aoc_01

import "core:os"
import "core:fmt"
import "core:strings"
import "core:strconv"


main :: proc() {

	input_bytes, oserror := os.read_entire_file("day-1/input.txt", context.temp_allocator)
	assert(oserror == nil, "unable to read input")
	input := string(input_bytes)
	defer free_all(context.temp_allocator)

	id_bag := make_map(map[uint]uint, context.allocator)
	defer delete_map(id_bag)

	for id_str in strings.split_lines_iterator(&input) {
		id, parse_ok := strconv.parse_uint(id_str)
		assert(parse_ok, "couldn't parse the ID")

		count, is_in_there := id_bag[id]
		if !is_in_there {
			id_bag[id] = 1
			count = 1
		} else {
			id_bag[id] = count+1
			count += 1
		}
	}

	Counted_ID :: struct {
		id: uint,
		count: uint,
	}
	top3: [3]Counted_ID = {
		{count = max(uint), id=0},
		{count = max(uint), id=0},
		{count = max(uint), id=0},
	}

	for id, count in id_bag {
		for top_entry, i in top3 {
			if top_entry.count > count {
				if i < 2 { top3[i+1] = top_entry }
				top3[i] = {id, count}
				break
			}
		}
	}

	top_product: uint = 1
	for top_entry in top3 {
		top_product *= top_entry.id
	}
	fmt.println(top_product)
}