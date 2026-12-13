package procfs

import "core:strings"

Mem_Stats :: struct {
	total_kb:     u64,
	available_kb: u64,
	swap_total:   u64,
	swap_free:    u64,
}

read_mem :: proc() -> (stats: Mem_Stats, ok: bool) {
	text := read_text("/proc/meminfo") or_return

	for line in strings.split_lines_iterator(&text) {
		switch {
		case strings.has_prefix(line, "MemTotal:"):
			stats.total_kb, _ = parse_kv_u64(line)
		case strings.has_prefix(line, "MemAvailable:"):
			stats.available_kb, _ = parse_kv_u64(line)
		case strings.has_prefix(line, "SwapTotal:"):
			stats.swap_total, _ = parse_kv_u64(line)
		case strings.has_prefix(line, "SwapFree:"):
			stats.swap_free, _ = parse_kv_u64(line)
		}
	}

	return stats, true
}
