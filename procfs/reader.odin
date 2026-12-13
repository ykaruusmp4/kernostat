package procfs

import "core:os"
import "core:strconv"
import "core:strings"

read_text :: proc(
	path: string,
	allocator := context.temp_allocator,
) -> (
	content: string,
	ok: bool,
) {
	data, err := os.read_entire_file(path, allocator)
	if err != nil {
		return "", false
	}
	return string(data), true
}

parse_kv_u64 :: proc(line: string) -> (val: u64, ok: bool) {
	_, _, rest := strings.partition(line, ":")
	rest = strings.trim_space(rest)
	num_str, _, _ := strings.partition(rest, " ")
	return strconv.parse_u64(num_str)
}
