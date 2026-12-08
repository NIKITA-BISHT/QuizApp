INSERT INTO topic (name, description)
VALUES
('Data Structures', 'Arrays, linked lists, stacks, queues, trees, heaps, graphs, and hash tables'),
('Algorithms', 'Sorting, searching, recursion, dynamic programming, greedy algorithms, and graph traversals'),
('Operating Systems', 'Processes, threads, CPU scheduling, deadlocks, memory management, and file systems'),
('Database Management Systems', 'Relational model, SQL, normalization, transactions, ACID properties, and indexing'),
('Computer Networks', 'OSI and TCP/IP models, IP addressing, routing protocols, HTTP/HTTPS, and network security'),
('Object-Oriented Programming', 'Encapsulation, inheritance, polymorphism, abstraction, and SOLID design principles'),
('Computer Architecture', 'Digital logic, CPU organization, pipelining, cache memory, and instruction sets'),
('Software Engineering', 'SDLC models, Agile methodologies, version control, software testing, and design patterns'),
('Theory of Computation', 'Finite automata, regular expressions, context-free grammars, Turing machines, and decidability'),
('Cybersecurity Fundamentals', 'Cryptography, authentication, network attacks, web vulnerabilities, and secure protocols')
ON CONFLICT (name) DO NOTHING;