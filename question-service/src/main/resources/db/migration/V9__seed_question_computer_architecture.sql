INSERT INTO question
(topic_id, question_text, option_a, option_b, option_c, option_d,
 correct_option, difficulty, explanation)
VALUES
    -- EASY (10)
    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'Which component of the CPU performs arithmetic and bitwise logical operations?',
     'Control Unit (CU)', 'Arithmetic Logic Unit (ALU)', 'Program Counter (PC)', 'Instruction Register (IR)',
     'B', 'EASY', 'The ALU executes arithmetic calculations (add, subtract) and logical operations (AND, OR, XOR).'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What does the Program Counter (PC) hold in a typical processor?',
     'Current arithmetic result', 'Memory address of the next instruction to fetch', 'Top of the hardware stack', 'Interrupt priority mask',
     'B', 'EASY', 'The Program Counter points to the address of the next instruction in memory.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'Which level of the memory hierarchy is typically fastest and closest to the CPU cores?',
     'Magnetic HDD', 'Main DRAM', 'CPU Registers and L1 Cache', 'Optical disc',
     'C', 'EASY', 'Registers and L1 cache sit directly on or right next to the CPU core for sub-nanosecond to single-cycle access.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What is the basic fetch-decode-execute cycle?',
     'How an OS schedules threads', 'The sequence a CPU follows to retrieve an instruction, interpret it, and run it', 'How a compiler optimizes loops', 'How a network switch forwards frames',
     'B', 'EASY', 'Processors repeatedly fetch an instruction from memory, decode its opcode/operands, and execute it.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What does RISC stand for in processor architecture?',
     'Reduced Instruction Set Computer', 'Random Instruction Sequence Core', 'Register Internal Storage Chip', 'Reconfigurable Instruction System Controller',
     'A', 'EASY', 'RISC architectures favor simpler, fixed-width or regular instructions that often execute in one clock cycle.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'Which logic gate outputs 1 only when all of its inputs are 1?',
     'OR', 'AND', 'XOR', 'NAND',
     'B', 'EASY', 'An AND gate produces a high (1) output solely when every input line is 1.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'Which logic gate outputs 1 when its inputs differ (exclusive OR)?',
     'AND', 'NOR', 'XOR', 'XNOR',
     'C', 'EASY', 'XOR (exclusive-OR) outputs 1 when the two inputs are not equal.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What does clock frequency (measured in GHz) indicate about a processor?',
     'Total cache size in gigabytes', 'Number of clock cycles per second (billions of cycles/sec)', 'Number of PCIe lanes', 'Instruction set bit width',
     'B', 'EASY', '1 GHz corresponds to 1 billion clock cycles per second.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'Which memory technology is standard for main system RAM and requires periodic refreshing to retain bits?',
     'SRAM', 'DRAM', 'Flash NAND', 'EEPROM',
     'B', 'EASY', 'Dynamic RAM (DRAM) stores bits as charge in capacitors that leak over time and must be refreshed.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What is endianness in computer memory?',
     'Byte ordering (big-endian vs. little-endian) of multi-byte values in memory', 'Number of cores per socket', 'Clock duty cycle percentage', 'Cache associativity count',
     'A', 'EASY', 'Endianness defines whether the most significant byte or least significant byte is stored at the lowest memory address.'),

    -- MEDIUM (10)
    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What is instruction pipelining?',
     'Running multiple independent programs on separate sockets', 'Overlapping execution of multiple instructions across sequential pipeline stages', 'Compressing instructions in RAM', 'Disabling branch prediction',
     'B', 'MEDIUM', 'Pipelining splits instruction execution into stages (e.g., IF, ID, EX, MEM, WB) so a new instruction starts each cycle.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'Which type of pipeline hazard occurs when an instruction needs a result that an earlier instruction has not yet produced?',
     'Structural hazard', 'Data hazard', 'Control hazard', 'Thermal hazard',
     'B', 'MEDIUM', 'Data hazards (RAW, WAR, WAW) arise from read/write dependencies between overlapping instructions.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What is a control (branch) hazard in a pipelined CPU?',
     'A cache line eviction', 'Uncertainty about the next instruction address before a conditional branch is resolved', 'A parity error on the data bus', 'A division by zero exception',
     'B', 'MEDIUM', 'Branches can change control flow, so fetching sequential instructions before branch evaluation may waste cycles if mispredicted.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What is the difference between spatial locality and temporal locality in caching?',
     'Spatial refers to nearby addresses; temporal refers to recently accessed data being reused soon', 'Spatial applies only to SSDs; temporal applies only to registers', 'There is no difference', 'Spatial means read-only; temporal means write-through',
     'A', 'MEDIUM', 'Spatial locality exploits adjacent memory accesses, while temporal locality exploits repeated access to the same address.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'How does a write-back cache differ from a write-through cache?',
     'Write-back updates memory immediately on every store; write-through delays memory writes', 'Write-back updates only the cache line initially and writes to backing memory when the dirty line is evicted', 'Write-back disables caching for writes', 'Write-through uses no tags',
     'B', 'MEDIUM', 'Write-back reduces memory write traffic by marking modified lines dirty and flushing them upon eviction.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'In a direct-mapped cache, how is a memory address mapped to a cache set?',
     'Fully associatively to any line', 'To a single specific cache line index determined by address bits', 'At random on each access', 'Sorted by value size',
     'B', 'MEDIUM', 'Direct-mapped caches assign each block to exactly one line index, which can cause conflict misses.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What does an N-way set-associative cache improve over a direct-mapped cache?',
     'It removes the need for tag comparisons', 'It reduces conflict misses by allowing a mapped set to hold N candidate blocks', 'It makes main memory non-volatile', 'It eliminates cache coherence protocols',
     'B', 'MEDIUM', 'Set associativity provides N slots per set so two frequently used conflicting blocks can coexist in the same set.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What is the purpose of a branch predictor in modern CPUs?',
     'Encrypting instructions in L2 cache', 'Guessing branch outcomes/targets early to keep the instruction pipeline filled', 'Balancing voltage across cores', 'Converting assembly into source code',
     'B', 'MEDIUM', 'Accurate branch prediction avoids pipeline stalls/flushes across conditional jumps and loops.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What is the primary distinction between von Neumann and Harvard architectures?',
     'Von Neumann shares instruction and data memory address spaces; Harvard separates instruction and data paths/memories', 'Harvard uses only decimal arithmetic; von Neumann uses binary', 'Von Neumann has no registers', 'Harvard forbids caching',
     'A', 'MEDIUM', 'Von Neumann uses a unified memory/bus for code and data, whereas Harvard separates instruction and data memories/buses.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What does operand forwarding (bypassing) do in a pipelined processor?',
     'Flushes the entire pipeline on every load', 'Routes an ALU result directly from a later stage back to an earlier stage input without waiting for register write-back', 'Sends operands over the network', 'Doubles clock speed automatically',
     'B', 'MEDIUM', 'Forwarding resolves many RAW data hazards without stalling by passing computed values directly between pipeline latches.'),

    -- HARD (10)
    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What is cache coherence in a multicore shared-memory system?',
     'Ensuring all cores observe a consistent view of shared memory locations when local caches hold copies', 'Compressing L3 cache lines', 'Aligning instructions to 64-byte boundaries', 'Preventing integer overflow',
     'A', 'HARD', 'Cache coherence protocols (such as MESI/MOESI) track line states across cores so stale copies are invalidated or updated.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'In the MESI cache coherence protocol, what does the ''E'' (Exclusive) state indicate?',
     'The line is modified and differs from main memory', 'The line is clean, matches main memory, and is present in no other core''s cache', 'The line is invalid and must be fetched', 'The line is shared across all cores and dirty',
     'B', 'HARD', 'Exclusive means the current cache holds the sole clean copy, allowing a write without an immediate bus invalidation message.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What is false sharing in multicore cache performance?',
     'Two cores reading the exact same read-only variable', 'Two cores modifying distinct variables that happen to reside on the same cache line, causing ping-pong invalidations', 'A cache miss caused by cold start', 'A page fault in user space',
     'B', 'HARD', 'Even though variables do not logically overlap, sharing a cache line (typically 64 bytes) causes coherence invalidations.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What is out-of-order (OoO) execution with register renaming?',
     'Executing independent instructions as soon as operands are ready while mapping architectural registers to physical registers to eliminate false dependencies', 'Running instructions in reverse order permanently', 'Disabling interrupts during loops', 'Executing code only on the GPU',
     'A', 'HARD', 'Register renaming removes WAW and WAR hazards so independent instructions can execute and commit cleanly via a reorder buffer.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What is Simultaneous Multithreading (SMT, e.g., Hyper-Threading)?',
     'Placing two physical chips on one motherboard', 'Sharing a single physical core''s execution resources across multiple architectural thread contexts to hide latency stalls', 'Running threads only on separate GPUs', 'Doubling L1 data cache capacity',
     'B', 'HARD', 'SMT duplicates architectural state (registers/PC) per logical thread while sharing execution units and caches on one core.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'Why is Amdahl''s Law important when parallelizing a workload across P processors?',
     'It proves speedup is unlimited as P grows', 'It shows the serial (non-parallelizable) fraction limits maximum theoretical speedup even with infinite processors', 'It states memory latency is always zero', 'It only applies to sorting algorithms',
     'B', 'HARD', 'Speedup <= 1 / ((1 - p) + p / P), so any sequential portion p caps overall speedup as P -> infinity.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What is a load-use data hazard in a classic 5-stage pipeline?',
     'A branch misprediction on a jump instruction', 'An instruction immediately following a LOAD tries to read the loaded value before the memory stage completes', 'A structural conflict on the ALU', 'An unaligned stack pointer',
     'B', 'HARD', 'Because memory read finishes at the end of MEM, an immediate dependent instruction may still stall for 1 cycle even with forwarding.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What is Non-Uniform Memory Access (NUMA) in multi-socket servers?',
     'All memory banks have identical latency from every CPU core', 'Memory access latency depends on whether memory is attached to the local CPU node or a remote socket', 'Memory is addressed in base-10', 'Cache lines have variable sizes per variable',
     'B', 'HARD', 'NUMA assigns local memory nodes to processor sockets; accessing remote socket memory incurs higher latency and cross-link traffic.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'Which hazard type occurs when two instructions in the pipeline require the same hardware resource (such as a single unified memory port) in the same cycle?',
     'Structural hazard', 'RAW hazard', 'Control hazard', 'Coherence hazard',
     'A', 'HARD', 'Structural hazards arise from hardware resource contention when sufficient duplicate units are not available.'),

    ((SELECT id FROM topic WHERE name = 'Computer Architecture'),
     'What is speculative execution, and why does a reorder buffer (ROB) or commit stage matter?',
     'Guessing future inputs from disk; ROB compresses binaries', 'Executing instructions ahead of branch/exception resolution; ROB commits results in program order and rolls back mis-speculated work', 'Running code without a clock; ROB sets voltage', 'Disabling virtual memory; ROB formats SSDs',
     'B', 'HARD', 'Speculative execution improves throughput, while in-order retirement via the ROB preserves precise exceptions and architectural state.');