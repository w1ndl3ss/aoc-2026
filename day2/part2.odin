package aoc_02

import "core:fmt"
import "core:os"
import "core:strings"
import "core:sort"

Waypoint :: enum { R = 6, O = 1, Y = 2, G = 3, B = 4, V = 5 }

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

	program := transmute([]u8)strings.trim_space(string(input))

	sort.quick_sort_proc(program, proc(a, b: byte) -> int {
		a := char2waypoint(a)
		b := char2waypoint(b)
		return int(b - a)
	})

	robot_at := Waypoint.R
	total_distance: int

	for point in program {
		waypoint := char2waypoint(point)

		distance := int(waypoint - robot_at)
		distance = distance <= 0 ? len(Waypoint) + distance : distance

		// fmt.printfln("{} -> {} = {}", robot_at, waypoint, distance)

		total_distance += distance
		robot_at = waypoint
	}

	fmt.print("distance:", total_distance)
}
