INSERT INTO question
(topic_id, question_text, option_a, option_b, option_c, option_d,
 correct_option, difficulty, explanation)
VALUES
    -- EASY (10)
    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What is the primary role of an operating system kernel?',
     'Compile high-level code', 'Manage hardware resources and system calls', 'Render web browsers', 'Design user interfaces only',
     'B', 'EASY', 'The kernel acts as the core bridge between software applications and hardware resources like CPU, memory, and I/O.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'Which process state indicates that a process is ready to run and waiting only for CPU allocation?',
     'Blocked', 'Ready', 'Terminated', 'New',
     'B', 'EASY', 'A process in the Ready state has all required resources except CPU time.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What is a thread often called within an operating system?',
     'Heavyweight process', 'Lightweight process', 'Virtual address space', 'File descriptor',
     'B', 'EASY', 'Threads share the same process address space and resources, making context switching lighter than between processes.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'Which memory management technique divides physical memory into fixed-size blocks called frames?',
     'Segmentation', 'Paging', 'Swapping', 'Overlays',
     'B', 'EASY', 'Paging maps logical pages into fixed-size physical memory frames.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What is a deadlock in concurrent programming?',
     'A CPU overheating event', 'Processes waiting indefinitely for resources held by each other', 'A disk sector failure', 'A memory leak in user space',
     'B', 'EASY', 'Deadlock occurs when a cycle of processes blocks forever while waiting for locks held by others in the cycle.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'Which scheduling algorithm assigns each process a fixed time slice in circular order?',
     'Shortest Job First', 'Round Robin', 'First-Come, First-Served', 'Priority Non-Preemptive',
     'B', 'EASY', 'Round Robin rotates processes through a ready queue using a fixed quantum to ensure fair responsiveness.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What happens during a context switch?',
     'The OS boots from firmware', 'The CPU saves the current process state and loads another process''s state', 'RAM is defragmented', 'System calls are disabled permanently',
     'B', 'EASY', 'Context switching preserves register/PCB state of the outgoing process and restores the incoming process.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'Which type of memory is volatile and loses its contents when power is removed?',
     'SSD', 'HDD', 'RAM', 'ROM',
     'C', 'EASY', 'Random Access Memory (RAM) is volatile storage used for active code and data.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What does virtual memory allow a program to do?',
     'Bypass hardware protection', 'Execute even when its full address space is larger than physical RAM', 'Eliminate disk I/O completely', 'Run without an operating system',
     'B', 'EASY', 'Virtual memory uses page tables and secondary storage so programs can use address spaces exceeding physical RAM.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'Which system call is used in Unix-like systems to create a new child process?',
     'exec()', 'fork()', 'kill()', 'chmod()',
     'B', 'EASY', 'fork() creates a new child process by duplicating the calling process.'),

    -- MEDIUM (10)
    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'Which four Coffman conditions are all necessary for a deadlock to occur?',
     'Mutual exclusion, hold and wait, no preemption, circular wait', 'Paging, segmentation, thrashing, spooling', 'Preemption, starvation, aging, swapping', 'Mutual exclusion, round robin, semaphores, pipes',
     'A', 'MEDIUM', 'All four Coffman conditions must hold simultaneously for a resource deadlock to be possible.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What is thrashing in an operating system?',
     'High CPU utilization with zero I/O', 'Excessive page faults causing the system to spend more time paging than executing', 'A virus overwriting the MBR', 'Thread starvation on multicore CPUs',
     'B', 'MEDIUM', 'Thrashing occurs when working sets exceed physical memory, triggering constant page-in and page-out activity.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'How does aging help solve priority scheduling starvation?',
     'Terminating low-priority processes', 'Gradually increasing the priority of processes waiting in the queue', 'Reducing the time quantum to zero', 'Moving waiting processes to swap space',
     'B', 'MEDIUM', 'Aging prevents indefinite starvation by raising waiting processes'' priority over time.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What is the difference between a mutex and a binary semaphore?',
     'Mutexes have ownership semantics; semaphores act as signaling counters', 'Semaphores only work across networks', 'Mutexes cannot block threads', 'There is no difference',
     'A', 'MEDIUM', 'Typically, the thread that locks a mutex must unlock it, whereas semaphores can be signaled by another thread.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'Which page replacement algorithm suffers from Belady''s anomaly for certain reference strings?',
     'Least Recently Used (LRU)', 'Optimal Page Replacement', 'First-In, First-Out (FIFO)', 'LRU Approximation (Second-Chance)',
     'C', 'MEDIUM', 'FIFO can experience more page faults with more frames (Belady''s anomaly), whereas stack algorithms like LRU do not.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What is internal fragmentation?',
     'Unused memory inside an allocated block', 'Free holes scattered between allocated blocks', 'Unallocated swap space on disk', 'Cache misses in L1 cache',
     'A', 'MEDIUM', 'Internal fragmentation happens when allocated memory is larger than requested, leaving slack inside the block.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'Which hardware component caches recent virtual-to-physical page translations to speed up address lookup?',
     'MMU', 'Translation Lookaside Buffer (TLB)', 'DMA Controller', 'I/O APIC',
     'B', 'MEDIUM', 'The TLB caches recent page table entries so most memory accesses avoid multi-level page table walks.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What is a race condition?',
     'A scheduling policy favoring fast threads', 'Outcome depending on non-deterministic timing/interleaving of concurrent accesses', 'A network packet collision', 'A hardware interrupt storm',
     'B', 'MEDIUM', 'Race conditions arise when concurrent threads access shared mutable state without proper synchronization.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'Which file allocation method stores file blocks as a chain of pointers where each block points to the next?',
     'Contiguous allocation', 'Linked allocation', 'Indexed allocation', 'Bitmap allocation',
     'B', 'MEDIUM', 'Linked allocation links blocks via pointers, avoiding external fragmentation at the cost of sequential traversal.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What is the purpose of copy-on-write (COW) during process creation?',
     'Encrypting pages before writing to disk', 'Sharing pages until a process modifies one, then copying only that page', 'Copying the entire heap immediately', 'Disabling virtual memory',
     'B', 'MEDIUM', 'Copy-on-write defers page duplication until a write occurs, making process creation much faster.'),

    -- HARD (10)
    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What does Banker''s Algorithm determine before granting a resource request?',
     'Optimal CPU burst length', 'Whether granting the request keeps the system in a safe state', 'Minimum number of page frames needed', 'File system inode count',
     'B', 'HARD', 'Banker''s Algorithm checks that at least one safe execution sequence exists after hypothetically allocating resources.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What is priority inversion, and how does priority inheritance mitigate it?',
     'A low-priority task holds a lock needed by a high-priority task; inheritance temporarily boosts the holder''s priority', 'High-priority tasks run in user mode; inheritance moves them to kernel mode', 'Two threads have equal priority; inheritance breaks ties randomly', 'Timers fire late; inheritance disables interrupts',
     'A', 'HARD', 'Priority inheritance raises the lock-holding low-priority thread''s priority to the blocked high-priority thread''s priority.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'In a 4-level paging system with 4 KB pages, why are multi-level page tables used instead of a single flat page table?',
     'They eliminate TLB misses', 'They avoid allocating huge contiguous page tables for sparse address spaces', 'They double physical RAM capacity', 'They remove the need for page fault handlers',
     'B', 'HARD', 'Multi-level page tables allocate lower-level tables on demand, saving memory when address spaces are sparse.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What happens when a process accesses a valid virtual page that is currently marked as not present in physical memory?',
     'Segmentation fault', 'Minor or major page fault handled by the OS', 'Double fault and system halt', 'TLB flush without OS intervention',
     'B', 'HARD', 'A page fault traps to the OS, which loads the page from disk/swap (major) or maps an existing/zero page (minor) and retries.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'Which concurrency mechanism allows readers to read simultaneously while guaranteeing exclusive access for writers?',
     'Spinlock without fairness', 'Readers-Writer lock', 'Condition variable alone', 'Signal handler',
     'B', 'HARD', 'A readers-writer lock permits concurrent shared read access while serializing exclusive writes.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What is the difference between a soft link (symbolic link) and a hard link in Unix file systems?',
     'Hard links can span file systems; soft links cannot', 'Soft links store a path string and can break; hard links point directly to the same inode', 'Hard links work on directories for all users; soft links only work on files', 'Soft links increase the inode link count',
     'B', 'HARD', 'A hard link shares the underlying inode entry, whereas a symbolic link is a separate file containing a target pathname.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'Why are spinlocks generally preferred over blocking mutexes only for very short critical sections on multiprocessors?',
     'Spinlocks use zero CPU cycles while waiting', 'Spinning wastes CPU cycles on uniprocessors or long waits, but avoids sleep/wakeup overhead on short locks', 'Spinlocks can be held across I/O sleep calls', 'Spinlocks bypass cache coherence',
     'B', 'HARD', 'Busy-waiting burns CPU cycles, so it pays off only when expected lock hold times are shorter than context-switch overhead.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'In Linux/Unix, what does an inode store?',
     'File name and directory hierarchy', 'Metadata (permissions, timestamps, size, owner) and block pointers, excluding the file name', 'Only the raw file bytes', 'Active open file descriptor table for all processes',
     'B', 'HARD', 'Directory entries map names to inode numbers, while the inode itself holds file metadata and data block pointers.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What is a spurious wakeup in condition variable synchronization?',
     'A thread waking up from wait without a signal or even if the predicate is still false', 'A thread waking up before acquiring any lock', 'An interrupt caused by a dead battery', 'A deadlock resolved by hardware',
     'A', 'HARD', 'Condition variable waits can wake spuriously, which is why predicates are always checked in a while loop.'),

    ((SELECT id FROM topic WHERE name = 'Operating Systems'),
     'What is the role of Direct Memory Access (DMA) in high-throughput I/O?',
     'Compressing data inside CPU registers', 'Transferring data directly between I/O devices and RAM with minimal CPU intervention', 'Translating virtual addresses to physical addresses', 'Scheduling user threads across cores',
     'B', 'HARD', 'DMA offloads bulk block transfers to a dedicated controller so the CPU can execute other work.');