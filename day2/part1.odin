package aoc_02

import "core:fmt"
import "core:os"
import "core:strings"

Waypoint :: enum { R, O, Y, G, B, V }

char2waypoint :: proc(c: u8) -> Waypoint {
	switch c {
	case 'r': return .R
	case 'o': return .O
	case 'y': return .Y
	case 'g': return .G
	case 'b': return .B
	case 'v': return .V
	}
	fmt.panicf("invalid waypoint: {}", c)
}

main :: proc() {
	input, read_err := os.read_entire_file("day2/input.txt", context.allocator)
	assert(read_err == nil, "unable to read input")
	defer delete(input, context.allocator)

	program := transmute([]byte)strings.trim_space(string(input))
	robot_at: Waypoint = .R
	total_distance := 0

	for caret in program {
		waypoint := char2waypoint(caret)

		distance := int(waypoint - robot_at)
		distance = distance <= 0 ? len(Waypoint) + distance : distance

		// fmt.printfln("{} -> {} = {}", robot_at, waypoint, distance)

		total_distance += distance
		robot_at = waypoint
	}
	fmt.println(total_distance)
}
