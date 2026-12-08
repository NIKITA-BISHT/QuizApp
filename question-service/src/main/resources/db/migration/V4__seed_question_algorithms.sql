INSERT INTO question
(topic_id, question_text, option_a, option_b, option_c, option_d,
 correct_option, difficulty, explanation)
VALUES
    -- EASY (10)
    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'What is the time complexity of Binary Search on a sorted array of n elements?',
     'O(n)', 'O(log n)', 'O(n log n)', 'O(1)',
     'B', 'EASY', 'Binary search halves the remaining search interval at each step, giving O(log n) time.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'Which prerequisite must hold before applying Binary Search on an array?',
     'All elements must be positive', 'The array must be sorted', 'The array length must be a power of 2', 'No duplicate values may exist',
     'B', 'EASY', 'Binary search relies on element ordering to discard half of the search space on each comparison.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'What is the worst-case time complexity of Bubble Sort?',
     'O(n)', 'O(n log n)', 'O(n^2)', 'O(log n)',
     'C', 'EASY', 'Bubble sort compares adjacent elements across nested loops, leading to O(n^2) comparisons in the worst case.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'Which algorithmic paradigm solves a problem by breaking it into independent subproblems, solving them recursively, and combining results?',
     'Greedy', 'Divide and Conquer', 'Backtracking', 'Branch and Bound',
     'B', 'EASY', 'Divide and Conquer splits problems into disjoint subproblems (e.g., Merge Sort) and merges their solutions.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'What is the best-case time complexity of Linear Search?',
     'O(1)', 'O(log n)', 'O(n)', 'O(n^2)',
     'A', 'EASY', 'If the target element is at the very first index, linear search finds it in a single comparison, O(1).'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'Which sorting algorithm repeatedly selects the smallest unsorted element and swaps it into its final position?',
     'Insertion Sort', 'Selection Sort', 'Merge Sort', 'Quick Sort',
     'B', 'EASY', 'Selection sort finds the minimum element in the unsorted suffix and places it at the current boundary.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'What does Big-O notation primarily describe in algorithm analysis?',
     'Exact runtime in seconds', 'Upper bound on growth rate', 'Lower bound on memory', 'Average CPU clock cycles',
     'B', 'EASY', 'Big-O characterizes the asymptotic upper bound of an algorithm''s time or space growth as input size increases.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'Which of the following sorting algorithms is inherently stable?',
     'Heap Sort', 'Quick Sort', 'Merge Sort', 'Selection Sort',
     'C', 'EASY', 'Merge sort preserves the relative order of equal elements when merging subarrays.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'What condition terminates a recursive function?',
     'Recursive step', 'Base case', 'Stack overflow', 'Loop invariant',
     'B', 'EASY', 'A base case returns a direct result without making further recursive calls, preventing infinite recursion.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'What is the time complexity of Insertion Sort when the input array is already sorted?',
     'O(n^2)', 'O(n log n)', 'O(n)', 'O(1)',
     'C', 'EASY', 'Each element is compared once with its predecessor and no shifts occur, taking O(n) time.'),

    -- MEDIUM (10)
    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'What is the worst-case time complexity of Quick Sort?',
     'O(n log n)', 'O(n^2)', 'O(n)', 'O(log n)',
     'B', 'MEDIUM', 'When the pivot consistently picks the smallest or largest element, partitions become unbalanced, causing O(n^2) time.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'Which two properties must a problem exhibit to be solved effectively using Dynamic Programming?',
     'Greedy choice and sorting', 'Optimal substructure and overlapping subproblems', 'Disjoint subproblems and monotonicity', 'Bipartiteness and acyclicity',
     'B', 'MEDIUM', 'Dynamic Programming caches solutions to overlapping subproblems that combine via optimal substructure.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'Which graph algorithm finds the shortest path from a single source in a graph with non-negative edge weights?',
     'Kruskal''s Algorithm', 'Dijkstra''s Algorithm', 'Prim''s Algorithm', 'Floyd-Warshall Algorithm',
     'B', 'MEDIUM', 'Dijkstra''s algorithm greedily relaxes the closest unvisited vertex, assuming all edge weights are non-negative.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'What is the time complexity of Merge Sort across best, average, and worst cases?',
     'O(n)', 'O(n log n)', 'O(n^2)', 'O(log n)',
     'B', 'MEDIUM', 'Merge sort always divides the array in half and merges in linear time, guaranteeing O(n log n).'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'Which approach in Dynamic Programming avoids recursion overhead by iteratively filling a table from smallest subproblems upward?',
     'Memoization', 'Tabulation', 'Backtracking', 'Iterative Deepening',
     'B', 'MEDIUM', 'Tabulation is the bottom-up DP technique that builds solutions iteratively in a table.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'Which algorithm constructs a Minimum Spanning Tree (MST) by sorting all edges and adding them if they do not form a cycle?',
     'Prim''s Algorithm', 'Dijkstra''s Algorithm', 'Kruskal''s Algorithm', 'Bellman-Ford Algorithm',
     'C', 'MEDIUM', 'Kruskal''s algorithm sorts edges by weight and uses Union-Find to add safe edges without cycles.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'What is the auxiliary space complexity of standard Merge Sort on an array of size n?',
     'O(1)', 'O(log n)', 'O(n)', 'O(n log n)',
     'C', 'MEDIUM', 'Merge sort requires a temporary auxiliary array of size O(n) to merge sorted halves.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'Which algorithm is used to linearly order vertices of a Directed Acyclic Graph (DAG) such that every directed edge u -> v has u before v?',
     'Topological Sort', 'Tarjan''s SCC', 'Floyd Cycle Detection', 'A* Search',
     'A', 'MEDIUM', 'Topological sorting orders DAG vertices according to their dependency directions.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'Why does the greedy approach work for the Fractional Knapsack problem but fail for the 0/1 Knapsack problem?',
     'Fractional knapsack has negative weights', 'Items can be divided to fill remaining capacity completely', '0/1 knapsack is NP-complete', 'Greedy cannot sort ratios',
     'B', 'MEDIUM', 'Taking fractions of the highest value-to-weight item guarantees full capacity utilization with maximum value.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'What is the time complexity of Counting Sort when sorting n integers in the range 0 to k?',
     'O(n log n)', 'O(n + k)', 'O(n * k)', 'O(k log n)',
     'B', 'MEDIUM', 'Counting sort counts occurrences in O(n) and accumulates/places elements across range k in O(n + k) time.'),

    -- HARD (10)
    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'Which shortest-path algorithm can handle negative edge weights and detect negative-weight cycles reachable from the source?',
     'Dijkstra''s Algorithm', 'Bellman-Ford Algorithm', 'Prim''s Algorithm', 'BFS',
     'B', 'HARD', 'Bellman-Ford relaxes all edges V - 1 times and checks on the V-th pass if any distance can still decrease.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'Using the Master Theorem, what is the asymptotic complexity of the recurrence T(n) = 2T(n/2) + n?',
     'O(n)', 'O(n log n)', 'O(n^2)', 'O(log n)',
     'B', 'HARD', 'Here a = 2, b = 2, so n^(log_b a) = n^1 = f(n), which falls into Case 2 giving Theta(n log n).'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'What is the time complexity of the Floyd-Warshall all-pairs shortest path algorithm for a graph with V vertices?',
     'O(V^2)', 'O(V^3)', 'O(E log V)', 'O(V * E)',
     'B', 'HARD', 'Floyd-Warshall runs three nested loops over all V vertices, yielding O(V^3) time complexity.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'What is the worst-case time complexity of the Knuth-Morris-Pratt (KMP) pattern matching algorithm for text length n and pattern length m?',
     'O(n * m)', 'O(n + m)', 'O(n log m)', 'O(m^2)',
     'B', 'HARD', 'KMP builds the LPS array in O(m) and scans the text without backtracking in O(n), totaling O(n + m).'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'Which complexity class contains decision problems that are both in NP and NP-hard?',
     'P', 'NP-Complete', 'PSPACE', 'co-NP',
     'B', 'HARD', 'NP-Complete problems belong to NP and every problem in NP can be reduced to them in polynomial time.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'What is the optimal time complexity to find the Longest Increasing Subsequence (LIS) of an array of length n?',
     'O(n^2)', 'O(n log n)', 'O(n)', 'O(2^n)',
     'B', 'HARD', 'Maintaining a tails array and updating positions via binary search solves LIS in O(n log n) time.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'Which algorithm finds Strongly Connected Components (SCCs) in a directed graph in O(V + E) time using two DFS passes?',
     'Kosaraju''s Algorithm', 'Kruskal''s Algorithm', 'Ford-Fulkerson Algorithm', 'Edmonds-Karp Algorithm',
     'A', 'HARD', 'Kosaraju''s algorithm runs DFS on the original graph to record finish times, then runs DFS on the transposed graph.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'In the Ford-Fulkerson method for maximum flow, what does Edmonds-Karp use to find augmenting paths?',
     'Depth-First Search', 'Breadth-First Search', 'Dijkstra''s Algorithm', 'A* Search',
     'B', 'HARD', 'Edmonds-Karp uses BFS to always pick the shortest augmenting path in terms of edge count, bounding time to O(V * E^2).'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'What is the time complexity of finding the k-th smallest element in an unsorted array using the Median-of-Medians selection algorithm in the worst case?',
     'O(n log n)', 'O(n)', 'O(n^2)', 'O(log n)',
     'B', 'HARD', 'Median-of-Medians guarantees a good pivot split in every step, ensuring deterministic O(n) worst-case runtime.'),

    ((SELECT id FROM topic WHERE name = 'Algorithms'),
     'Which heuristic property ensures that the A* search algorithm is guaranteed to find an optimal shortest path?',
     'Monotonicity only', 'Admissibility (never overestimating true cost)', 'Overestimating by a constant factor', 'Zero heuristic value everywhere',
     'B', 'HARD', 'An admissible heuristic h(n) <= h*(n) guarantees A* never overlooks a lower-cost path to the goal.');