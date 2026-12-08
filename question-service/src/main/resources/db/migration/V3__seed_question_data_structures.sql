INSERT INTO question
(topic_id, question_text, option_a, option_b, option_c, option_d,
 correct_option, difficulty, explanation)
VALUES
    -- EASY (10)
    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'Which data structure follows the Last-In, First-Out (LIFO) principle?',
     'Queue', 'Stack', 'Linked List', 'Binary Tree',
     'B', 'EASY', 'A stack inserts and removes elements from the same end (top), following LIFO.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'What is the time complexity of accessing an element by index in a standard array?',
     'O(1)', 'O(log n)', 'O(n)', 'O(n log n)',
     'A', 'EASY', 'Arrays store elements in contiguous memory, allowing direct address calculation in O(1) time.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'Which data structure follows the First-In, First-Out (FIFO) principle?',
     'Stack', 'Priority Queue', 'Queue', 'Graph',
     'C', 'EASY', 'A queue inserts elements at the rear and removes them from the front, following FIFO.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'In a singly linked list, what does the last node''s next pointer store?',
     'Address of the head node', 'NULL', 'Address of the previous node', 'Length of the list',
     'B', 'EASY', 'The tail node of a singly linked list points to NULL to indicate the end of the list.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'What is the maximum number of children a node can have in a binary tree?',
     '1', '2', '3', 'Unlimited',
     'B', 'EASY', 'Each node in a binary tree has at most two children: left and right.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'Which data structure is primarily used to implement recursion in programming languages?',
     'Queue', 'Hash Table', 'Call Stack', 'Doubly Linked List',
     'C', 'EASY', 'The call stack stores activation records for active function calls in LIFO order.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'Which of the following is a linear data structure?',
     'Binary Search Tree', 'Graph', 'Array', 'Trie',
     'C', 'EASY', 'An array arranges elements sequentially in a single level, making it linear.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'What is the minimum number of queues needed to implement a stack?',
     '1', '2', '3', '4',
     'B', 'EASY', 'Two queues are typically used so elements can be transferred to expose the most recently added item.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'In a max-heap, where is the largest element always located?',
     'At the leftmost leaf', 'At the root node', 'At the rightmost leaf', 'At the middle level',
     'B', 'EASY', 'The max-heap property ensures every parent is greater than or equal to its children, placing the maximum at the root.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'Which operation adds an element to the top of a stack?',
     'Enqueue', 'Pop', 'Push', 'Peek',
     'C', 'EASY', 'Push inserts a new element onto the top of a stack.'),

    -- MEDIUM (10)
    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'What is the worst-case time complexity of inserting an element into a singly linked list when only the head pointer is given?',
     'O(1) at tail, O(n) at head', 'O(1) at head, O(n) at tail', 'O(log n) everywhere', 'O(n) everywhere',
     'B', 'MEDIUM', 'Inserting at the head updates one pointer in O(1), while reaching the tail requires traversing all n nodes in O(n).'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'Which traversal of a Binary Search Tree (BST) yields its elements in sorted ascending order?',
     'Preorder', 'Postorder', 'Inorder', 'Level-order',
     'C', 'MEDIUM', 'Inorder traversal (Left, Root, Right) visits BST nodes in non-decreasing sorted order.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'What is the primary advantage of a circular queue over a linear array-based queue?',
     'Faster search time', 'Reuses empty spaces left by dequeued elements', 'Supports priority ordering', 'Requires no pointers',
     'B', 'MEDIUM', 'A circular queue wraps around to index 0, preventing false overflow when front slots are freed.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'Which collision resolution technique in hashing stores colliding keys inside the hash table array itself?',
     'Separate Chaining', 'Open Addressing', 'Bucket Hashing with Linked Lists', 'Radix Splitting',
     'B', 'MEDIUM', 'Open addressing probes for another empty slot within the table array rather than using external chains.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'What is the height of a complete binary tree with n nodes?',
     'O(n)', 'O(log n)', 'O(n log n)', 'O(sqrt(n))',
     'B', 'MEDIUM', 'A complete binary tree fills levels completely from left to right, keeping its height floor(log2(n)).'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'Which data structure is best suited for implementing an Undo/Redo feature in a text editor?',
     'One Queue', 'Two Stacks', 'Min-Heap', 'Adjacency Matrix',
     'B', 'MEDIUM', 'One stack tracks performed actions for Undo, and a second stack stores undone actions for Redo.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'How many edges does a tree with V vertices always have?',
     'V', 'V - 1', 'V + 1', '2V',
     'B', 'MEDIUM', 'A connected acyclic graph (tree) with V vertices always contains exactly V - 1 edges.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'Which data structure is used for Breadth-First Search (BFS) traversal of a graph?',
     'Stack', 'Queue', 'Min-Heap', 'Disjoint Set',
     'B', 'MEDIUM', 'BFS explores neighbors level by level using a FIFO queue.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'In a doubly linked list, how many pointers must be updated when deleting a middle node?',
     '1', '2', '3', '4',
     'B', 'MEDIUM', 'Only the next pointer of the predecessor and the prev pointer of the successor need to be updated.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'What is the time complexity of building a binary heap from an unsorted array of n elements using Floyd''s algorithm?',
     'O(n log n)', 'O(n)', 'O(log n)', 'O(n^2)',
     'B', 'MEDIUM', 'Bottom-up heapify takes linear O(n) time because most nodes are near the bottom and sift down very few levels.'),

    -- HARD (10)
    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'What is the maximum allowed balance factor difference between the left and right subtrees of any node in an AVL tree?',
     '0', '1', '2', 'log n',
     'B', 'HARD', 'An AVL tree maintains strict height balance such that |height(left) - height(right)| <= 1 for every node.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'Which self-balancing tree structure is most commonly used in database indexing and file systems to minimize disk I/O?',
     'AVL Tree', 'Red-Black Tree', 'B+ Tree', 'Splay Tree',
     'C', 'HARD', 'B+ Trees have high branching factors that keep tree height very shallow and link leaf nodes for fast range scans.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'What is the amortized time complexity per operation of Disjoint Set Union (Union-Find) with both path compression and union by rank?',
     'O(1)', 'O(alpha(n))', 'O(log n)', 'O(log* n)',
     'B', 'HARD', 'Combining path compression and union by rank yields O(alpha(n)), where alpha(n) is the inverse Ackermann function.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'In a Red-Black Tree, what color must every newly inserted node initially be before rebalancing?',
     'Black', 'Red', 'Alternating by depth', 'Same as its parent',
     'B', 'HARD', 'New nodes are colored Red so that the black-height property of all paths is not immediately violated.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'Which data structure answers range sum queries and supports point updates on an array of size n in O(log n) time using only O(n) space?',
     'Sparse Table', 'Fenwick Tree (Binary Indexed Tree)', 'Trie', 'Skip List',
     'B', 'HARD', 'A Fenwick Tree uses a single array of size n + 1 to support both prefix sum queries and point updates in O(log n).'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'What is the space complexity of storing a sparse directed graph with V vertices and E edges using an adjacency list?',
     'O(V^2)', 'O(V + E)', 'O(E log V)', 'O(V * E)',
     'B', 'HARD', 'An adjacency list stores V vertex headers and E edge entries, requiring O(V + E) memory.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'Which probabilistic data structure tests set membership with zero false negatives but possible false positives?',
     'Count-Min Sketch', 'Bloom Filter', 'HyperLogLog', 'Skip List',
     'B', 'HARD', 'A Bloom filter uses multiple hash functions on a bit array; a 0 bit guarantees non-membership, while 1 bits may collide.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'In a Trie storing W words of average length L over an alphabet of size Sigma, what is the time complexity to search for a word?',
     'O(W)', 'O(L)', 'O(log W)', 'O(L * W)',
     'B', 'HARD', 'Searching a Trie traverses one node per character of the query string, taking O(L) time independent of W.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'What problem occurs in linear probing hash tables when consecutive occupied slots form long contiguous blocks?',
     'Secondary clustering', 'Primary clustering', 'Rehashing loop', 'Double hashing collision',
     'B', 'HARD', 'Primary clustering happens in linear probing as contiguous runs of occupied slots grow and increase average probe lengths.'),

    ((SELECT id FROM topic WHERE name = 'Data Structures'),
     'Which tree rotation is required when a node is inserted into the right subtree of the left child of an unbalanced AVL node?',
     'Single Left Rotation', 'Single Right Rotation', 'Left-Right Double Rotation', 'Right-Left Double Rotation',
     'C', 'HARD', 'An LR imbalance requires a left rotation on the left child followed by a right rotation on the unbalanced ancestor.');