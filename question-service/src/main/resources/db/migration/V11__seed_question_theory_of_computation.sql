INSERT INTO question
(topic_id, question_text, option_a, option_b, option_c, option_d,
 correct_option, difficulty, explanation)
VALUES
    -- EASY (10)
    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What is an alphabet (Sigma) in formal language theory?',
     'A single grammar production rule', 'A finite, non-empty set of symbols', 'An infinite set of strings', 'A halting state of a Turing machine',
     'B', 'EASY', 'An alphabet is a finite, non-empty set of symbols used to construct strings over it.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What is a string over an alphabet Sigma?',
     'A finite sequence of symbols chosen from Sigma', 'A directed graph with cycles', 'A truth table', 'A memory address',
     'A', 'EASY', 'A string is a finite sequence of symbols from the alphabet, including the empty string (epsilon or lambda).'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What does a Deterministic Finite Automaton (DFA) have for each state and input symbol?',
     'Arbitrarily many possible next states', 'Exactly one well-defined next state', 'An unbounded stack', 'Two read/write tapes',
     'B', 'EASY', 'In a DFA, the transition function maps each (state, symbol) pair to a single next state with no epsilon transitions.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What does a Nondeterministic Finite Automaton (NFA) allow that a standard DFA does not?',
     'Arbitrary memory tape access', 'Multiple next states for a symbol and epsilon (empty-string) transitions', 'Arithmetic registers', 'Unbounded recursion depth',
     'B', 'EASY', 'NFAs can transition on epsilon or branch to zero, one, or multiple states on an input symbol.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'Which class of languages is recognized by finite automata and described by regular expressions?',
     'Context-free languages', 'Regular languages', 'Context-sensitive languages', 'Recursively enumerable languages',
     'B', 'EASY', 'DFAs, NFAs, and regular expressions all define the exact same class: regular languages.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What additional memory structure does a Pushdown Automaton (PDA) have compared to a finite automaton?',
     'A LIFO stack', 'A FIFO queue', 'A hash map', 'A two-dimensional grid',
     'A', 'EASY', 'A PDA pairs finite control with a stack, allowing it to recognize context-free languages.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'Which type of grammar is most directly associated with context-free languages and programming language syntax?',
     'Regular grammar', 'Context-Free Grammar (CFG)', 'Unrestricted grammar', 'Type-0 grammar',
     'B', 'EASY', 'Context-free grammars use productions of the form A -> gamma where A is a single non-terminal.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What is a Turing Machine?',
     'A mechanical calculator from the 1800s', 'A mathematical model of computation with a finite control and an unbounded read/write tape', 'A finite automaton with two stacks', 'A sorting algorithm',
     'B', 'EASY', 'A Turing machine reads/writes symbols on an infinite/unbounded tape and moves its head left or right.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'In a DFA, what does it mean for an input string to be accepted?',
     'The machine halts on any state after 10 steps', 'Starting from the start state and reading all symbols, the machine ends in an accept (final) state', 'The machine visits every state at least once', 'The input has even length',
     'B', 'EASY', 'A DFA accepts a string if processing all its characters leads to a designated accepting state.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What does the Kleene star (*) applied to a language L produce?',
     'Only strings of length 1', 'The set of all finite concatenations of zero or more strings from L (including the empty string)', 'The complement of L', 'Only even-length strings',
     'B', 'EASY', 'L* includes the empty string (zero concatenations) plus all strings formed by concatenating any finite number of strings from L.'),

    -- MEDIUM (10)
    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'Do DFAs and NFAs recognize the same class of languages?',
     'No, NFAs recognize strictly more languages', 'Yes, every NFA can be converted into an equivalent DFA via subset construction', 'No, DFAs recognize context-free languages', 'Yes, but only for binary alphabets',
     'B', 'MEDIUM', 'Subset construction converts any NFA into an equivalent DFA (potentially with up to 2^n states).'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'Which of the following languages is NOT regular?',
     'Strings over {0,1} ending in 01', 'All strings of even length over {a,b}', '{ 0^n 1^n | n >= 0 }', 'Strings containing the substring aba',
     'C', 'MEDIUM', '{ 0^n 1^n | n >= 0 } requires counting an unbounded number of 0s to match 1s, exceeding finite-state memory.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What is the Pumping Lemma for regular languages primarily used to prove?',
     'That a language is regular', 'That a given language is NOT regular (by contradiction)', 'That a Turing machine always halts', 'That P equals NP',
     'B', 'MEDIUM', 'The Pumping Lemma states a necessary property of regular languages; showing a language violates it proves it is not regular.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'Are regular languages closed under complementation, union, and intersection?',
     'No, only under union', 'Yes, regular languages are closed under union, intersection, complementation, concatenation, and Kleene star', 'Only for finite languages', 'Only under concatenation',
     'B', 'MEDIUM', 'Regular languages enjoy broad closure properties under standard set and language operations.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'Why are context-free languages NOT closed under intersection in general?',
     'Context-free grammars cannot have empty productions', 'Intersecting two CFLs can enforce two independent matching counts, such as { a^n b^n c^n }', 'PDAs cannot read epsilon', 'CFLs are always finite',
     'B', 'MEDIUM', 'For example, { a^n b^n c^m } intersect { a^m b^n c^n } yields { a^n b^n c^n }, which is not context-free.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What is ambiguity in a Context-Free Grammar?',
     'A grammar with more than three non-terminals', 'A grammar where some string has two or more distinct leftmost derivations or parse trees', 'A grammar that generates the empty language', 'A grammar with left recursion',
     'B', 'MEDIUM', 'Ambiguity is a property of a grammar when a single valid string admits multiple distinct parse trees.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What is a decidable (recursive) language?',
     'A language accepted by a Turing machine that halts (accept or reject) on every input', 'A language with no grammar', 'A language recognizable only by a DFA', 'A language with infinitely many symbols',
     'A', 'MEDIUM', 'A language is decidable if a decider Turing machine always terminates with either accept or reject on all inputs.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What is the difference between a decidable language and a recognizable (recursively enumerable) language?',
     'Decidable machines always halt; recognizable machines accept strings in the language but may loop forever on strings not in the language', 'Recognizable languages are always finite', 'Decidable languages cannot use tapes', 'There is no difference',
     'A', 'MEDIUM', 'A Turing recognizer is guaranteed to halt and accept members, whereas a decider halts on both members and non-members.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'Which normal form restricts every context-free grammar production to A -> BC or A -> a (plus S -> epsilon if needed)?',
     'Chomsky Normal Form (CNF)', 'Greibach Normal Form', 'Backus-Naur Normal Form', 'Disjunctive Normal Form',
     'A', 'MEDIUM', 'Chomsky Normal Form requires binary non-terminal productions (A -> BC) or single terminal productions (A -> a).'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'Are deterministic PDAs (DPDAs) equivalent in power to nondeterministic PDAs (NPDAs)?',
     'Yes, both recognize all CFLs', 'No, NPDAs recognize strictly more languages (all CFLs), whereas DPDAs recognize deterministic CFLs', 'No, DPDAs recognize Turing-complete languages', 'Yes, via subset construction',
     'B', 'MEDIUM', 'Unlike finite automata, nondeterminism adds genuine language-recognition power to pushdown automata.'),

    -- HARD (10)
    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What does the Halting Problem state?',
     'No program can run for more than 1,000 steps', 'There is no general algorithm (Turing machine) that decides for all arbitrary (program, input) pairs whether the program halts or loops forever', 'All C programs eventually halt', 'Halting can be decided only for 1-line programs',
     'B', 'HARD', 'Alan Turing proved the Halting Problem is undecidable using a diagonalization / self-reference argument.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What does Rice''s Theorem state about non-trivial semantic properties of Turing-recognizable languages?',
     'Every semantic property of a Turing machine''s language is decidable', 'Every non-trivial property of the language recognized by a Turing machine is undecidable', 'Only syntactic properties are undecidable', 'Halting is decidable for recognizable languages',
     'B', 'HARD', 'Rice''s Theorem generalizes undecidability to any non-trivial property of the recognized language (behavior), not syntax.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What is the Church-Turing Thesis?',
     'A formal theorem proved from Peano axioms', 'The hypothesis that any intuitively computable function/algorithm can be computed by a Turing machine', 'The claim that P != NP', 'A rule for converting regexes to CFGs',
     'B', 'HARD', 'The Church-Turing Thesis links informal algorithmic computability with formal models like Turing machines and lambda calculus.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'Why does the Pumping Lemma for regular languages have a condition that the pumped substring must have length <= p (where p is the pumping length)?',
     'To ensure the string is empty', 'Because in a DFA with p states, a repetition of states must occur within the first p symbols of a string of length >= p', 'To force the string to be a palindrome', 'To make the language context-free',
     'B', 'HARD', 'By pigeonhole principle, visiting p + 1 states over the first p characters guarantees a cycle within length <= p.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What does a reduction A <=_m B (mapping reduction) from problem A to problem B imply if B is decidable?',
     'A is also decidable', 'A is undecidable', 'B is NP-complete', 'A and B have identical inputs',
     'A', 'HARD', 'If A reduces to B and we have a decider for B, we can decide A by transforming inputs and running B''s decider.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'If problem A is undecidable and reduces to problem B (A <=_m B), what follows about B?',
     'B must be decidable', 'B is also undecidable', 'B is regular', 'B is in P',
     'B', 'HARD', 'If B were decidable, A would also be decidable via the reduction—contradicting A''s undecidability.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'In the Chomsky Hierarchy, which automata correspond to Type-0, Type-1, Type-2, and Type-3 grammars respectively?',
     'Turing machine, Linear bounded automaton, Pushdown automaton, Finite automaton', 'Finite automaton, PDA, LBA, Turing machine', 'PDA, DFA, Turing machine, LBA', 'Turing machine, PDA, DFA, LBA',
     'A', 'HARD', 'Type-0 (unrestricted) = TM; Type-1 (context-sensitive) = LBA; Type-2 (context-free) = PDA; Type-3 (regular) = FA.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'Which language is recognized by a Linear Bounded Automaton (LBA)?',
     'Regular languages', 'Context-sensitive languages', 'Decidable languages without space bounds', 'All non-recognizable languages',
     'B', 'HARD', 'An LBA is a restricted Turing machine whose tape is bounded to a constant multiple of the input length, matching context-sensitive languages.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'What is the Myhill-Nerode theorem used for in automata theory?',
     'Computing shortest paths in weighted graphs', 'Characterizing regular languages via equivalence classes and determining the minimum state count of a DFA', 'Proving NP-hardness of SAT', 'Eliminating left recursion in LL(1) grammars',
     'B', 'HARD', 'Myhill-Nerode gives both a necessary and sufficient condition for regularity and yields the unique minimal DFA state count.'),

    ((SELECT id FROM topic WHERE name = 'Theory of Computation'),
     'When is a language L called co-recognizable (co-Turing-recognizable)?',
     'Its complement (Sigma* - L) is Turing-recognizable', 'L is accepted by a 1-state DFA', 'L contains only finite strings', 'L is context-free',
     'A', 'HARD', 'A language is co-recognizable when its complement is recognizable; a language is decidable iff it is both recognizable and co-recognizable.');