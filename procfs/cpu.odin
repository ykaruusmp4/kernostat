package procfs

import "core:strings"

Cpu_Times :: struct {
	user, nice, system, idle, iowait: u64,
}

read_cpu :: proc() -> (times: Cpu_Times, ok: bool) {
	text := read_text("/proc/stat") or_return
	// Aqui você faz o parse da primeira linha ("cpu  ...")
	return times, true
}
