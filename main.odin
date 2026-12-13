package main

import "core:fmt"
import "core:time"
import "procfs"

main :: proc() {
	for {
		defer free_all(context.temp_allocator)

		if mem, ok := procfs.read_mem(); ok {
			fmt.printf("RAM Livre: %d MB\n", mem.available_kb / 1024)
		}

		if cpu, ok := procfs.read_cpu(); ok {
			fmt.printf("CPU Idle: %d\n", cpu.idle)
		}

		time.sleep(1 * time.Second)
	}
}
