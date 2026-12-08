INSERT INTO question
(topic_id, question_text, option_a, option_b, option_c, option_d,
 correct_option, difficulty, explanation)
VALUES
    -- EASY (10)
    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is encapsulation in Object-Oriented Programming?',
     'Inheriting behavior from multiple classes', 'Bundling data and methods that operate on the data while restricting direct access to internal state', 'Overloading operators in C++', 'Compiling code into machine instructions',
     'B', 'EASY', 'Encapsulation hides internal fields behind controlled accessors/methods to protect invariants.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'Which OOP concept allows a child class (subclass) to acquire properties and behaviors from a parent class (superclass)?',
     'Abstraction', 'Inheritance', 'Serialization', 'Garbage collection',
     'B', 'EASY', 'Inheritance enables a derived class to reuse and extend fields and methods of a base class.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is polymorphism in OOP?',
     'Ability of different objects or methods to respond to the same interface/call in distinct ways', 'Deleting unused objects automatically', 'Storing objects in relational tables', 'Preventing instantiation of a class',
     'A', 'EASY', 'Polymorphism allows a single interface or base reference to invoke behavior suited to the concrete object or signature.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is abstraction in OOP?',
     'Exposing only essential features while hiding complex implementation details', 'Making every field public', 'Duplicating code across classes', 'Replacing classes with global variables',
     'A', 'EASY', 'Abstraction focuses on what an object does rather than how its internal mechanics work.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'In OOP, what is an object?',
     'A blueprint or template for creating instances', 'A concrete instance of a class holding state and behavior', 'A compiler error', 'A static utility function',
     'B', 'EASY', 'A class is the blueprint/type definition, and an object is a runtime instance created from it.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is a constructor?',
     'A method that destroys an object when it goes out of scope', 'A special block/method invoked when creating an object to initialize its state', 'A collection of static constants', 'An interface with no methods',
     'B', 'EASY', 'Constructors initialize a new object''s fields and setup state upon instantiation.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'Which access modifier typically restricts member access strictly to within the declaring class itself?',
     'public', 'protected', 'private', 'default/package',
     'C', 'EASY', 'private members are encapsulated within their own class and not directly accessible outside it.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is method overriding?',
     'Defining multiple methods with the same name but different parameter lists in the same scope', 'A subclass providing its own implementation of a method inherited from a superclass', 'Declaring a method as final', 'Converting a float to an integer',
     'B', 'EASY', 'Overriding redefines an inherited instance method in a subclass with the same signature.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is method overloading?',
     'Throwing an exception inside a method', 'Defining multiple methods with the same name and different parameter lists', 'Inheriting from two interfaces', 'Making a class abstract',
     'B', 'EASY', 'Overloading uses the same method name with distinct parameter types, counts, or order.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is composition in OOP?',
     'Building complex objects by combining references to other objects ("has-a" relationship)', 'Inheriting from a superclass ("is-a" relationship)', 'Using global static variables', 'Hiding compiler warnings',
     'A', 'EASY', 'Composition models a "has-a" relationship where an object delegates tasks to component objects it owns or holds.'),

    -- MEDIUM (10)
    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What does the ''S'' in SOLID design principles stand for?',
     'Single Responsibility Principle', 'State Synchronization Principle', 'Strict Inheritance Principle', 'Service Locator Principle',
     'A', 'MEDIUM', 'SRP states a class or module should have one clear reason to change (one cohesive responsibility).'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What does the Open/Closed Principle state?',
     'Classes should be open for modification and closed for extension', 'Software entities should be open for extension but closed for modification', 'All classes must be open to public mutation', 'APIs must be closed to external callers',
     'B', 'MEDIUM', 'OCP encourages adding new behavior via extension (new classes/polymorphism) rather than altering existing tested code.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is the Liskov Substitution Principle (LSP)?',
     'Subtypes must be substitutable for their base types without breaking program correctness', 'Base classes must depend on concrete subclasses', 'Interfaces must have only one method', 'Constructors must be private',
     'A', 'MEDIUM', 'If S is a subtype of T, objects of type T can be replaced with objects of type S without altering expected behavior.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is the Interface Segregation Principle (ISP)?',
     'Clients should not be forced to depend on methods they do not use', 'All interfaces must extend a single god interface', 'Concrete classes should never implement interfaces', 'Interfaces should contain mutable state',
     'A', 'MEDIUM', 'ISP favors small, focused interfaces over large monolithic ones so implementers are not burdened with unused methods.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is the Dependency Inversion Principle (DIP)?',
     'High-level modules should depend on low-level concrete classes', 'High-level modules and low-level modules should both depend on abstractions', 'Every dependency must be instantiated with new inside the caller', 'Abstract classes cannot have constructors',
     'B', 'MEDIUM', 'DIP decouples high-level policy from low-level details by depending on abstractions/interfaces.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'How does an abstract class generally differ from an interface in languages like Java or C#?',
     'Abstract classes can hold instance state/fields and constructors; interfaces primarily define contracts (and default/static behavior)', 'Interfaces can extend classes; abstract classes cannot', 'Abstract classes cannot have concrete methods', 'Interfaces cannot be implemented by classes',
     'A', 'MEDIUM', 'An abstract class can maintain instance state and partial implementation, while an interface defines a behavioral contract.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is dynamic (runtime) dispatch?',
     'Resolving method calls at compile time based on declared variable type', 'Resolving overridden method calls at runtime based on the actual object''s runtime class', 'Inlining every function call during linking', 'Checking types only with comments',
     'B', 'MEDIUM', 'Dynamic dispatch selects the overridden method implementation based on the actual runtime object type.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is aggregation compared to composition?',
     'Aggregation represents a looser "has-a" relationship where parts can exist independently of the whole', 'Aggregation requires private inner classes only', 'Composition allows shared ownership across unrelated containers', 'There is no conceptual difference',
     'A', 'MEDIUM', 'In aggregation, contained objects can outlive or exist independently of the aggregate container.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'Why is favoring composition over inheritance often recommended in large codebases?',
     'Inheritance always runs slower than composition', 'Deep inheritance hierarchies create tight coupling and fragile base-class issues', 'Composition eliminates the need for tests', 'Inheritance cannot be used with polymorphism',
     'B', 'MEDIUM', 'Composition reduces coupling and avoids rigid class hierarchies when requirements or behaviors change.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is a immutable object in OOP?',
     'An object whose observable state cannot be modified after construction', 'An object that cannot be garbage collected', 'A static class with no methods', 'An object serialized to XML',
     'A', 'MEDIUM', 'Immutable objects keep their state constant after creation, simplifying thread safety and reasoning.'),

    -- HARD (10)
    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is the "diamond problem" in object-oriented programming?',
     'A circular dependency between two packages', 'Ambiguity when a class inherits from two classes that share a common ancestor with the same member', 'A memory leak caused by cyclic references', 'A race condition on a singleton instance',
     'B', 'HARD', 'If class D inherits from B and C, and both B and C inherit from A, ambiguous members or duplicate base subobjects can arise.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'Which classic violation of Liskov Substitution occurs when a Square inherits from a Rectangle with mutable setWidth/setHeight?',
     'StackOverflowError', 'Mutating width unexpectedly mutates height, breaking caller assumptions about independent dimensions', 'Compilation failure due to missing interface', 'Deadlock in setter methods',
     'B', 'HARD', 'A Square constrains width == height, so code expecting a Rectangle to vary width and height independently can fail.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is covariance vs. contravariance in generic or function type systems?',
     'Covariance preserves subtyping direction; contravariance reverses subtyping direction (commonly on parameter types)', 'Covariance means immutable; contravariance means mutable', 'Covariance only applies to primitives', 'Contravariance disables type checking',
     'A', 'HARD', 'If A is a subtype of B, covariant types preserve A -> B, whereas contravariant types reverse it to B -> A.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'Why is double-checked locking with a shared flag unsafe in multithreaded languages without volatile/memory-barrier guarantees?',
     'It locks the database twice', 'Instruction reordering can expose a partially constructed object reference before initialization completes', 'It causes infinite recursion', 'It prevents garbage collection',
     'B', 'HARD', 'Without proper memory visibility/ordering guarantees, another thread may observe a non-null reference to an uninitialized object.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is the difference between a shallow copy and a deep copy of an object graph?',
     'Shallow copy duplicates referenced child objects recursively; deep copy copies only top-level fields', 'Shallow copy copies top-level fields and references to existing child objects; deep copy recursively clones referenced objects', 'Deep copy only works on primitives', 'Shallow copy deletes the original object',
     'B', 'HARD', 'A shallow copy shares references to nested objects, whereas a deep copy creates independent clones of nested objects too.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'In OOP design, what is a "fragile base class" problem?',
     'A base class that cannot be compiled on 64-bit systems', 'Changes to a base class inadvertently break subclasses due to hidden coupling or overridden assumptions', 'A class with too many private constructors', 'A class without a default constructor',
     'B', 'HARD', 'Subclasses can rely on implicit call sequences or internal behavior of a base class that change during maintenance.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What does Dependency Injection (DI) achieve in practice?',
     'It compiles source code at runtime', 'It supplies an object''s dependencies from outside rather than having the object construct or look them up itself', 'It turns all methods into static methods', 'It replaces unit tests with integration tests',
     'B', 'HARD', 'DI separates object construction from usage, making components easier to configure, reuse, and test in isolation.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is a mixin or trait in object-oriented/object-composed languages?',
     'A database stored procedure', 'A reusable unit of methods/behavior meant to be mixed into classes to compose capabilities without full multiple-inheritance complexity', 'A serialized JSON payload', 'A hardware interrupt vector',
     'A', 'HARD', 'Mixins and traits provide composable behavior blocks that classes can incorporate cleanly.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'Why does violating encapsulation via public mutable fields harm maintainability?',
     'Public fields cannot be read in loops', 'Callers directly depend on internal representation, making future refactoring or invariant enforcement risky', 'Public fields cannot hold object references', 'Compilers forbid public fields in classes',
     'B', 'HARD', 'Exposing mutable internals directly couples callers to data layout and bypasses validation or invariant checks.'),

    ((SELECT id FROM topic WHERE name = 'Object-Oriented Programming'),
     'What is the "Law of Demeter" (Principle of Least Knowledge) in object-oriented design?',
     'An object should only talk to its immediate friends (direct collaborators) and avoid chaining through distant objects', 'Every class must have at least five methods', 'All fields must be final/read-only', 'Inheritance depth must never exceed two',
     'A', 'HARD', 'Avoiding chains like a.getB().getC().doSomething() reduces coupling to internal structures of intermediate objects.');