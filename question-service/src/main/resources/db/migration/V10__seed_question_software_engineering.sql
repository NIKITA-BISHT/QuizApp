INSERT INTO question
(topic_id, question_text, option_a, option_b, option_c, option_d,
 correct_option, difficulty, explanation)
VALUES
    -- EASY (10)
    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What does SDLC stand for in software engineering?',
     'System Data Life Cycle', 'Software Development Life Cycle', 'Standard Deployment Logic Code', 'Source Dependency Link Control',
     'B', 'EASY', 'SDLC describes the phases of building and maintaining software, from requirements and design to testing, deployment, and maintenance.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'Which characteristic is typical of the traditional Waterfall model?',
     'Sequential phases where each stage largely completes before the next begins', 'Short iterations with continuous customer feedback', 'Zero upfront documentation', 'Daily production releases by default',
     'A', 'EASY', 'Waterfall treats development as linear, sequential phases with milestone gates between stages.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'In Agile / Scrum, what is a sprint?',
     'A bug triage meeting', 'A time-boxed iteration (commonly 1 to 4 weeks) to build a usable increment', 'A production outage postmortem', 'A database backup job',
     'B', 'EASY', 'A sprint is a fixed-length development cycle in Scrum aimed at delivering a potentially shippable increment.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'Which tool category is Git primarily used for?',
     'Container orchestration', 'Distributed version control', 'Relational query optimization', 'Log aggregation',
     'B', 'EASY', 'Git tracks code history, branches, and merges across distributed repositories.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What is a unit test?',
     'Testing the entire deployed system with real user traffic', 'Testing a small, isolated piece of code (like a function or class) independently', 'Measuring server rack power draw', 'Writing user manuals',
     'B', 'EASY', 'Unit tests verify individual units of logic quickly and deterministically, often mocking external dependencies.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What does CI/CD stand for?',
     'Code Inspection / Code Deletion', 'Continuous Integration / Continuous Delivery (or Deployment)', 'Centralized Index / Cache Distribution', 'Client Interface / Component Driver',
     'B', 'EASY', 'CI automates frequent building and testing of code changes; CD automates packaging and delivery/deployment to environments.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What is refactoring in software development?',
     'Adding new user-facing features', 'Restructuring internal code to improve readability and maintainability without changing external behavior', 'Deleting all test suites', 'Upgrading server hardware',
     'B', 'EASY', 'Refactoring cleans up internal design while preserving observable functionality.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What is a pull request (or merge request) used for in collaborative Git workflows?',
     'Deleting remote branches automatically', 'Proposing code changes for peer review and automated checks before merging into a target branch', 'Compiling C++ code into assembly', 'Rotating TLS certificates',
     'B', 'EASY', 'Pull/merge requests provide a structured place for code review, discussion, and CI verification prior to merge.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What is a regression bug?',
     'A feature that previously worked and breaks after a code change', 'A syntax typo caught by the compiler', 'A database query that runs in 1 ms', 'A UI font size preference',
     'A', 'EASY', 'Regression occurs when new changes or fixes accidentally break existing functionality.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'Which design pattern ensures a class has only one instance and provides a global access point to it?',
     'Observer', 'Singleton', 'Factory Method', 'Decorator',
     'B', 'EASY', 'The Singleton pattern restricts instantiation to a single shared instance.'),

    -- MEDIUM (10)
    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'Which GoF design pattern defines a one-to-many dependency so dependent objects are notified automatically when state changes?',
     'Strategy', 'Observer', 'Adapter', 'Command',
     'B', 'MEDIUM', 'The Observer pattern notifies subscribed listeners/observers whenever a subject updates its state.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'Which GoF design pattern encapsulates a family of algorithms, puts each in a separate class, and makes them interchangeable at runtime?',
     'Strategy', 'Facade', 'Prototype', 'Composite',
     'A', 'MEDIUM', 'The Strategy pattern lets callers swap algorithms (such as sorting, pricing, or compression) cleanly via a common interface.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What is technical debt?',
     'Unpaid cloud hosting invoices', 'Implied future rework cost incurred when taking shortcuts or deferring design cleanup for faster delivery', 'Open-source license royalties', 'Unused environment variables',
     'B', 'MEDIUM', 'Technical debt accumulates when expedient choices leave code harder to extend or maintain later.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What is the main difference between functional and non-functional requirements?',
     'Functional defines what the system does (behaviors/features); non-functional defines quality attributes (latency, scalability, security, reliability)', 'Functional requirements are optional; non-functional are always UI colors', 'There is no difference', 'Non-functional requirements cannot be measured',
     'A', 'MEDIUM', 'Functional requirements specify required behaviors/workflows, while non-functional requirements constrain how well the system performs them.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'Which design pattern converts the interface of a class into another interface that a client expects?',
     'Adapter', 'State', 'Memento', 'Flyweight',
     'A', 'MEDIUM', 'An Adapter bridges incompatible interfaces without modifying existing client or adaptee code.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What does the test pyramid generally recommend regarding test volume and speed?',
     'Many fast unit tests at the base, fewer integration tests in the middle, and a small focused set of end-to-end UI tests at the top', 'Only manual UI tests', 'Equal numbers of slow browser tests and unit tests', 'Zero unit tests and only production logs',
     'A', 'MEDIUM', 'Fast, isolated unit tests give rapid feedback at scale, while heavier end-to-end tests stay targeted on critical flows.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What is trunk-based development?',
     'Working on long-lived isolated branches for months before merging', 'Developers integrate small changes into a main trunk/branch frequently (at least daily) using short-lived branches or feature flags', 'Storing code only on local laptops', 'Deploying directly to production without version control',
     'B', 'MEDIUM', 'Trunk-based development keeps integration frequent and small, reducing painful merge conflicts and integration delays.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What is a feature flag (feature toggle) primarily used for?',
     'Encrypting source code in Git', 'Decoupling code deployment from feature release and enabling gradual rollouts or instant kill-switches', 'Replacing unit tests', 'Increasing CPU core count',
     'B', 'MEDIUM', 'Feature flags allow teams to ship dark code safely and toggle features on/off per user, environment, or percentage.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'Which testing technique focuses on verifying how separate modules or external services work together?',
     'Integration testing', 'Mutation testing', 'Static analysis', 'Rubber duck debugging',
     'A', 'MEDIUM', 'Integration testing checks interactions, contracts, and data flow across combined components or dependencies.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What is the primary purpose of an Architectural Decision Record (ADR)?',
     'Tracking daily sprint burndown points', 'Documenting significant architectural choices, their context, trade-offs, and consequences over time', 'Replacing API documentation', 'Scheduling on-call shifts',
     'B', 'MEDIUM', 'ADRs preserve why key technical decisions were made so future engineers understand the rationale and trade-offs.'),

    -- HARD (10)
    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What is a canary deployment, and how does it reduce release risk?',
     'Deploying to 100% of users on Friday night', 'Routing a small fraction of live traffic to the new version first to observe metrics/errors before full rollout', 'Rolling back by deleting the database', 'Testing only on synthetic mock data',
     'B', 'HARD', 'Canary releases expose a small traffic slice to the new build so regressions can be caught early with limited blast radius.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'How does a blue-green deployment work?',
     'Running two identical production environments (Blue and Green) and switching traffic between active and standby after verification', 'Deploying code directly into live customer browsers', 'Compiling code in two different programming languages', 'Running tests only in development',
     'A', 'HARD', 'Blue-green maintains two parallel environments so traffic can cut over cleanly and roll back quickly if needed.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What does the Circuit Breaker pattern prevent in distributed service calls?',
     'SQL injection in frontend forms', 'Repeatedly calling a failing or overloaded downstream service, allowing resource recovery and fast failure', 'DNS resolution of public domains', 'Git branch force-pushes',
     'B', 'HARD', 'When failures cross a threshold, an open circuit fails fast without waiting on timeouts or piling load onto a struggling dependency.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What is the difference between coupling and cohesion in modular software design?',
     'Coupling measures interdependence between modules; cohesion measures how focused and related a single module''s responsibilities are', 'Coupling is good and should be maximized; cohesion is bad', 'Cohesion measures network latency; coupling measures disk I/O', 'There is no difference',
     'A', 'HARD', 'Strong modular design aims for low coupling between components and high cohesion within each component.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'Why can naive retries in distributed systems worsen an outage ("retry storm")?',
     'Retries always succeed on the second attempt', 'Simultaneous retries from many clients multiply load on an already degraded service, keeping it overwhelmed', 'Retries delete cached responses', 'Retries disable load balancers',
     'B', 'HARD', 'Unbounded immediate retries amplify traffic spikes; backoff with jitter and retry budgets help prevent retry amplification.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What is contract testing (such as consumer-driven contracts) designed to verify?',
     'Legal terms of service agreements', 'That a service provider honors the request/response expectations agreed upon with its consumers without needing full end-to-end integration for every change', 'Database foreign key constraints', 'CPU instruction timing',
     'B', 'HARD', 'Contract testing validates API/message compatibility between producers and consumers independently and quickly.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What is idempotency in an API or operation, and why does it matter for retries?',
     'An operation is non-deterministic; it matters for logging', 'Repeating the same request multiple times produces the same final state as executing it once, making network retries safe', 'An operation runs only once per day', 'An operation requires authentication tokens',
     'B', 'HARD', 'Idempotency prevents duplicate charges or double-applied state changes when clients retry after uncertain network timeouts.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'What are the three traditional pillars of observability?',
     'Unit tests, code coverage, and lint rules', 'Logs, metrics, and distributed traces', 'HTML, CSS, and JavaScript', 'Backups, replicas, and snapshots',
     'B', 'HARD', 'Logs record discrete events, metrics aggregate numeric measurements over time, and traces follow requests across services.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'Which design pattern attaches additional responsibilities to an object dynamically without subclassing every combination?',
     'Decorator', 'Singleton', 'Prototype', 'Interpreter',
     'A', 'HARD', 'Decorator wraps an object in layers that add behavior before/after delegating to the wrapped component.'),

    ((SELECT id FROM topic WHERE name = 'Software Engineering'),
     'Why is Conway''s Law relevant to system architecture?',
     'It states cache size grows logarithmically', 'Organizations design systems that mirror their communication structures and team boundaries', 'It defines optimal sorting bounds', 'It requires all microservices to use one language',
     'B', 'HARD', 'Conway''s Law highlights how team boundaries, ownership, and communication paths shape architectural modularity.')
