INSERT INTO question
(topic_id, question_text, option_a, option_b, option_c, option_d,
 correct_option, difficulty, explanation)
VALUES
    -- EASY (10)
    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'Which SQL command is used to retrieve data from one or more tables?',
     'INSERT', 'SELECT', 'UPDATE', 'DELETE',
     'B', 'EASY', 'SELECT queries and retrieves rows from database tables.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'What property does a PRIMARY KEY enforce on a column or set of columns?',
     'Allows NULL values and duplicates', 'Uniquely identifies each row and disallows NULLs', 'Automatically creates a foreign key', 'Encrypts column values',
     'B', 'EASY', 'A primary key must contain unique, non-NULL values for every record in the table.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'Which SQL clause is used to filter rows based on a condition before grouping?',
     'GROUP BY', 'HAVING', 'WHERE', 'ORDER BY',
     'C', 'EASY', 'WHERE filters individual rows before aggregation and grouping occur.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'What does SQL stand for?',
     'Structured Query Language', 'Sequential Question Logic', 'Standard Queue Link', 'System Query Library',
     'A', 'EASY', 'SQL stands for Structured Query Language, used to define and manipulate relational data.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'Which constraint enforces referential integrity between two tables?',
     'CHECK', 'UNIQUE', 'FOREIGN KEY', 'DEFAULT',
     'C', 'EASY', 'A FOREIGN KEY links a column to a primary or unique key in another (or same) table.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'Which SQL aggregate function returns the total number of non-null matching rows or values?',
     'SUM()', 'AVG()', 'COUNT()', 'MAX()',
     'C', 'EASY', 'COUNT() counts matching rows or non-NULL values in a column.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'What does the ''A'' in ACID database transactions stand for?',
     'Availability', 'Atomicity', 'Aggregation', 'Authentication',
     'B', 'EASY', 'Atomicity ensures a transaction executes all its operations completely or rolls back entirely.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'Which SQL statement modifies existing rows in a table?',
     'ALTER', 'UPDATE', 'CREATE', 'TRUNCATE',
     'B', 'EASY', 'UPDATE changes values of existing columns in rows matching a condition.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'In a relational table, what do rows and columns correspond to in relational theory?',
     'Attributes and tuples', 'Tuples and attributes', 'Schemas and indexes', 'Views and triggers',
     'B', 'EASY', 'A row is a tuple (record) and a column is an attribute (field).'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'Which SQL clause filters groups produced by GROUP BY?',
     'WHERE', 'HAVING', 'DISTINCT', 'LIMIT',
     'B', 'EASY', 'HAVING applies filter conditions after GROUP BY and aggregate functions are evaluated.'),

    -- MEDIUM (10)
    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'What is the main goal of database normalization?',
     'Duplicate data across tables for faster writes', 'Reduce data redundancy and prevent update, insert, and delete anomalies', 'Disable foreign key constraints', 'Convert SQL tables into JSON documents',
     'B', 'MEDIUM', 'Normalization organizes attributes and tables to eliminate redundancy and anomalies.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'A relation is in First Normal Form (1NF) when:',
     'It has no transitive dependencies', 'Every attribute contains atomic (indivisible) values and rows are unique', 'Every determinant is a candidate key', 'It has no partial dependencies',
     'B', 'MEDIUM', '1NF requires atomic column values without repeating groups or multi-valued fields in a cell.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'Which JOIN returns all rows from the left table and matching rows from the right table (NULLs when unmatched)?',
     'INNER JOIN', 'LEFT JOIN', 'CROSS JOIN', 'NATURAL JOIN',
     'B', 'MEDIUM', 'LEFT JOIN preserves all left-table rows and fills right-side columns with NULL where no match exists.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'What is a dirty read in transaction concurrency?',
     'Reading data from a corrupted disk block', 'Reading uncommitted changes made by another concurrent transaction that may later roll back', 'Reading rows out of primary key order', 'Reading data without a WHERE clause',
     'B', 'MEDIUM', 'Dirty reads occur when a transaction reads uncommitted writes of another active transaction.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'What does a database index primarily speed up?',
     'Disk space reclamation', 'Point and range data lookups', 'Foreign key cascade deletions', 'Schema migrations',
     'B', 'MEDIUM', 'Indexes provide ordered or hashed lookup structures to locate matching rows without scanning the whole table.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'What is the difference between DELETE and TRUNCATE on a table?',
     'TRUNCATE can have a WHERE clause; DELETE cannot', 'DELETE removes matching rows and logs individual row deletions; TRUNCATE deallocates data pages quickly without row-by-row logging', 'DELETE drops the table schema', 'TRUNCATE never fires anything and always rolls back in autocommit mode',
     'B', 'MEDIUM', 'TRUNCATE resets/deallocates table data pages in bulk rather than logging each row deletion individually.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'When does a partial dependency violate Second Normal Form (2NF)?',
     'When a non-key attribute depends on only part of a composite candidate key', 'When a non-key attribute depends on another non-key attribute', 'When a column has NULL values', 'When two tables share a foreign key',
     'A', 'MEDIUM', '2NF applies to tables with composite keys and forbids non-prime attributes from depending on a proper subset of a candidate key.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'What is a non-repeatable (fuzzy) read?',
     'A query returning zero rows', 'Re-reading the same row within a transaction and seeing modified committed values from another transaction', 'A transaction reading its own uncommitted updates', 'A deadlock between two SELECT queries',
     'B', 'MEDIUM', 'Non-repeatable reads happen when another transaction updates and commits a row between two reads in the same transaction.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'Which isolation level prevents both dirty reads and non-repeatable reads in standard SQL?',
     'READ UNCOMMITTED', 'READ COMMITTED', 'REPEATABLE READ', 'AUTOCOMMIT OFF',
     'C', 'MEDIUM', 'REPEATABLE READ prevents dirty reads and non-repeatable reads (and in PostgreSQL also prevents phantom reads).'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'What is a composite (compound) key?',
     'A key that references two different databases', 'A candidate or primary key made up of two or more columns', 'A key that allows duplicate NULLs', 'A foreign key without an index',
     'B', 'MEDIUM', 'A composite key combines multiple columns to uniquely identify a row.'),

    -- HARD (10)
    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'When is a relation in Boyce-Codd Normal Form (BCNF)?',
     'For every non-trivial functional dependency X -> Y, X is a superkey', 'It has no multi-valued attributes', 'Every attribute is prime', 'It has at least one foreign key',
     'A', 'HARD', 'BCNF requires the left-hand side of every non-trivial functional dependency to be a superkey.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'What is a phantom read in relational transactions?',
     'A row disappears because of a hardware crash', 'New rows matching a search condition appear when re-running a query within the same transaction', 'A column changes its data type mid-query', 'An index becomes unindexed during a SELECT',
     'B', 'HARD', 'Phantom reads occur when concurrent transactions insert or delete rows that match an active query''s predicate.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'How does Multi-Version Concurrency Control (MVCC) avoid readers blocking writers?',
     'By locking the entire table during every SELECT', 'By keeping multiple versions of rows so readers see a consistent snapshot while writers create new versions', 'By disabling indexes during transactions', 'By forcing all writes to run single-threaded',
     'B', 'HARD', 'MVCC maintains row versions/snapshots so concurrent reads and writes can proceed without blocking each other.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'What is a covering index?',
     'An index built on all columns of the entire database', 'An index that contains all columns needed by a query so the engine avoids fetching table heap rows', 'A unique constraint on a primary key', 'An index stored only in RAM',
     'B', 'HARD', 'A covering index satisfies the query directly from index entries (index-only scan) without touching base table rows.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'In Two-Phase Locking (2PL), what is the difference between basic 2PL and Strict 2PL?',
     'Strict 2PL holds exclusive locks until the transaction commits or aborts', 'Strict 2PL forbids shared locks', 'Basic 2PL prevents all deadlocks automatically', 'Strict 2PL uses no locks at all',
     'A', 'HARD', 'Strict 2PL retains exclusive locks until commit/abort, preventing cascading aborts and dirty reads.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'What does a write-ahead log (WAL) guarantee before data pages are flushed to disk?',
     'Queries never use indexes', 'Log records describing changes are written to durable storage before corresponding data page modifications', 'All tables are automatically denormalized', 'Deadlocks are converted into timeouts',
     'B', 'HARD', 'WAL ensures crash recovery by persisting log entries before modified data pages hit persistent storage.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'Why can a B-tree index NOT be used efficiently for a leading-wildcard pattern like LIKE ''%abc''?',
     'B-trees cannot store string values', 'Entries are ordered from the start of the string, so suffixes do not preserve sort order', 'Wildcards always force a full table lock', 'Strings longer than 16 characters are skipped',
     'B', 'HARD', 'Because keys are sorted lexicographically from left to right, a leading ''%'' requires scanning all entries.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'What is a schedule called if its effect on the database is equivalent to some serial execution of the same transactions?',
     'Deadlocked schedule', 'Serializable schedule', 'Non-recoverable schedule', 'Cyclic schedule',
     'B', 'HARD', 'Serializability guarantees concurrent execution produces a state equivalent to running transactions one after another.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'In relational database design, what anomaly is Fourth Normal Form (4NF) specifically designed to eliminate?',
     'Transitive functional dependencies', 'Non-trivial multi-valued dependencies not implied by a superkey', 'Cyclic foreign keys', 'Missing primary keys',
     'B', 'HARD', '4NF eliminates redundant tuples caused by independent multi-valued dependencies on non-superkeys.'),

    ((SELECT id FROM topic WHERE name = 'Database Management Systems'),
     'What does EXPLAIN / EXPLAIN ANALYZE help a developer inspect in SQL?',
     'Database user passwords', 'The query execution plan, join strategies, index usage, and actual row/time costs', 'SQL syntax highlighting rules', 'Backup compression ratios',
     'B', 'HARD', 'Query plans show whether indexes, sequential scans, hash joins, or nested loops are chosen and where bottlenecks occur.');