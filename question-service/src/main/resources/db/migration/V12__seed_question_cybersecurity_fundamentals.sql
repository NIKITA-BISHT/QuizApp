INSERT INTO question
(topic_id, question_text, option_a, option_b, option_c, option_d,
 correct_option, difficulty, explanation)
VALUES
    -- EASY (10)
    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What do the three letters in the CIA triad of information security stand for?',
     'Confidentiality, Integrity, Availability', 'Control, Identity, Auditing', 'Cryptography, Inspection, Authorization', 'Compliance, Isolation, Access',
     'A', 'EASY', 'Confidentiality protects data from unauthorized disclosure, Integrity protects accuracy/tampering, and Availability ensures timely access.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is Multi-Factor Authentication (MFA)?',
     'Using a longer password on one site', 'Requiring two or more distinct verification factors (such as something you know, have, or are)', 'Storing passwords in plain text', 'Disabling login lockouts',
     'B', 'EASY', 'MFA combines independent factors—like a password plus a hardware key/authenticator app or biometric—to raise account security.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is phishing?',
     'Scanning open network ports with a firewall', 'Deceptive communication (such as emails or messages) tricking users into revealing credentials or executing malicious actions', 'Encrypting a hard drive with BitLocker', 'Updating operating system patches',
     'B', 'EASY', 'Phishing uses social engineering and spoofing to manipulate targets into compromising sensitive data or access.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is the difference between symmetric and asymmetric encryption?',
     'Symmetric uses one shared secret key; asymmetric uses a public/private key pair', 'Symmetric never uses keys; asymmetric only works on images', 'Asymmetric is always faster for bulk disk encryption', 'There is no difference',
     'A', 'EASY', 'Symmetric cryptography uses the same key for encryption and decryption, whereas asymmetric cryptography uses a public key and a private key.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What does the Principle of Least Privilege state?',
     'Give every user administrator access by default', 'Grant users, services, and processes only the minimum permissions needed to perform their legitimate tasks', 'Share one root password across the team', 'Remove all access controls in staging',
     'B', 'EASY', 'Least privilege limits potential damage if an account, key, or service is compromised.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'Which of the following is considered a strong password practice?',
     'Reusing the same password across all accounts', 'Using a long, unique passphrase or random password stored in a password manager', 'Writing passwords on a sticky note on the monitor', 'Using dictionary words with no length',
     'B', 'EASY', 'Length, randomness, and uniqueness per service protect against brute-force and credential-stuffing attacks.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is malware?',
     'A hardware firewall appliance', 'Malicious software designed to harm, exploit, or gain unauthorized access to systems', 'A TLS certificate authority', 'A backup verification checksum',
     'B', 'EASY', 'Malware is an umbrella term covering ransomware, trojans, worms, spyware, and other harmful code.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is a firewall primarily used for?',
     'Compiling source code securely', 'Monitoring and filtering network traffic based on security rules', 'Generating SSL/TLS private keys', 'Defragmenting storage volumes',
     'B', 'EASY', 'Firewalls inspect traffic at network or host boundaries and allow or block packets/connections per policy.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is a cryptographic hash function?',
     'A two-way cipher that decrypts back to plain text', 'A one-way function mapping arbitrary-size input to a fixed-size digest with collision/preimage resistance', 'A lossless image compression format', 'A symmetric session key',
     'B', 'EASY', 'Cryptographic hashes produce fixed-length digests and are designed to be one-way and collision-resistant.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What does HTTPS add over plain HTTP?',
     'Faster DNS lookups without encryption', 'TLS encryption, server authentication, and message integrity', 'Automatic SQL query caching', 'Static IP address assignment',
     'B', 'EASY', 'HTTPS wraps HTTP traffic inside TLS to protect confidentiality, integrity, and server identity.'),

    -- MEDIUM (10)
    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'How does SQL Injection occur, and how is it best prevented?',
     'By unvalidated network packets; prevented by disabling indexes', 'By concatenating untrusted user input directly into SQL queries; prevented by parameterized queries (prepared statements)', 'By weak TLS ciphers; prevented by using HTTP', 'By large JSON payloads; prevented by gzip compression',
     'B', 'MEDIUM', 'Parameterized queries bind user input as data rather than executable SQL syntax, blocking query structure tampering.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is Cross-Site Scripting (XSS)?',
     'A database privilege escalation bug', 'Injecting untrusted scripts that execute inside another victim user''s browser session in the context of a site', 'A router BGP route leak', 'A physical BIOS lock',
     'B', 'MEDIUM', 'XSS occurs when an application includes untrusted input in web output without proper context-aware encoding or sanitization.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'Why should passwords be stored using a slow salted hashing algorithm (such as Argon2, bcrypt, or PBKDF2) rather than plain MD5/SHA-256?',
     'Slow salted hashes can be decrypted back to the exact password', 'Salts defeat precomputed rainbow tables and slow work factors resist high-speed GPU brute-force guessing', 'MD5 is too long for databases', 'Salted hashes allow storing passwords in clear text',
     'B', 'MEDIUM', 'Unique per-user salts prevent identical-hash correlation and rainbow-table lookups, while tunable cost slows cracking attempts.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is Cross-Site Request Forgery (CSRF)?',
     'Stealing server RAM via hardware probes', 'Tricking an authenticated user''s browser into sending an unintended state-changing request to a target site where the user has an active session', 'Flooding a server with SYN packets', 'Cracking a Wi-Fi WPA3 handshake',
     'B', 'MEDIUM', 'CSRF exploits automatic credential inclusion (such as cookies) on cross-origin requests unless anti-CSRF tokens / SameSite / auth headers protect state changes.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is a Man-in-the-Middle (MitM) attack?',
     'A denial-of-service attack on a DNS root server', 'An attacker secretly relaying and potentially altering communication between two parties who believe they are communicating directly', 'A brute-force attack on an offline zip archive', 'A hardware failure in a RAID array',
     'B', 'MEDIUM', 'MitM attacks intercept or alter traffic in transit, which certificate validation and authenticated encryption help counter.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is the difference between authentication and authorization?',
     'Authentication verifies who/what an entity is; authorization determines what resources or actions that entity is permitted to access', 'Authorization happens before typing a username; authentication happens after logout', 'They mean the exact same thing', 'Authentication only applies to APIs',
     'A', 'MEDIUM', 'Authentication establishes identity (e.g., login/token verification), while authorization checks permissions/roles/policies.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What does a JSON Web Token (JWT) typically consist of?',
     'Header, Payload, and Signature', 'Username, Salt, and Hash', 'SYN, ACK, and FIN', 'Public Key, Private Key, and CSR',
     'A', 'MEDIUM', 'A standard JWS/JWT contains a header, payload claims, and a cryptographic signature to verify integrity/authenticity.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is a zero-day vulnerability?',
     'A bug that takes zero milliseconds to fix', 'A software flaw unknown to the vendor/defenders (or without a released patch) that may already be actively exploited', 'A vulnerability affecting only zero-byte files', 'An expired TLS certificate',
     'B', 'MEDIUM', 'Zero-day refers to flaws disclosed/exploited before a patch or defensive fix is available.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is ransomware?',
     'Adware that displays pop-up coupons', 'Malware that encrypts files or locks systems and demands payment (typically cryptocurrency) for decryption or release', 'A tool that scans for open ports', 'A browser extension for blocking trackers',
     'B', 'MEDIUM', 'Ransomware restricts access to data/systems via encryption or locking, making offline/immutable backups vital for recovery.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is the role of a Certificate Authority (CA) in public key infrastructure (PKI)?',
     'Encrypting local hard drives at boot', 'Verifying identities and issuing digitally signed certificates binding public keys to entities/domains', 'Assigning private IP addresses via DHCP', 'Blocking SQL injection queries',
     'B', 'MEDIUM', 'Clients trust root/intermediate CAs so they can verify that a server''s public key belongs to the intended domain.'),

    -- HARD (10)
    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is Perfect Forward Secrecy (PFS) in TLS connections?',
     'Encrypting all traffic with a single static RSA key forever', 'Using ephemeral session keys per connection so compromising a server''s long-term private key later cannot decrypt past recorded sessions', 'Disabling certificate expiration checks', 'Sending session keys in clear text before handshake',
     'B', 'HARD', 'Ephemeral key exchange (such as ECDHE) ensures past sessions stay confidential even if long-term private keys are later exposed.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is Server-Side Request Forgery (SSRF)?',
     'Injecting JavaScript into a user''s local storage', 'Tricking a server into making outbound HTTP/network requests to internal or unintended destinations on the attacker''s behalf', 'Overflowing a stack buffer in C', 'Poisoning an ARP cache on a LAN',
     'B', 'HARD', 'SSRF abuses server-side fetchers/webhooks to reach internal services, metadata endpoints, or restricted hosts.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'Why is ECB (Electronic Codebook) mode generally unsafe for encrypting structured data or images?',
     'It requires a 4096-bit key', 'Identical plaintext blocks produce identical ciphertext blocks, leaking structural patterns of the data', 'It cannot decrypt ciphertext', 'It only works on 1-byte blocks',
     'A', 'HARD', 'ECB lacks diffusion across blocks and no IV/nonce per block, preserving visible patterns in structured data.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is a timing side-channel attack, and how does constant-time comparison help prevent it?',
     'Flooding a server with requests; constant-time comparison blocks IPs', 'Inferring secrets (such as HMACs or keys) by measuring subtle execution-time differences; constant-time code avoids early exits dependent on secret data', 'Sniffing unencrypted Wi-Fi; constant-time adds random delays', 'Guessing salts from logs',
     'B', 'HARD', 'Early-exit string comparisons leak how many prefix bytes matched based on response time; constant-time routines avoid secret-dependent branches.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is the difference between encryption and authenticated encryption (such as AES-GCM or ChaCha20-Poly1305)?',
     'Authenticated encryption provides both confidentiality and integrity/authenticity verification; plain encryption alone does not guarantee tamper detection', 'Plain encryption cannot use keys', 'Authenticated encryption disables key rotation', 'There is no difference',
     'A', 'HARD', 'Unauthenticated encryption modes can be vulnerable to ciphertext manipulation/padding oracles if integrity is not verified.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'In OAuth 2.0, what security problem does PKCE (Proof Key for Code Exchange) specifically mitigate for public clients?',
     'SQL injection in authorization servers', 'Authorization code interception/injection attacks on clients that cannot safely keep a client secret', 'Expired TLS root certificates', 'DNS cache poisoning',
     'B', 'HARD', 'PKCE binds the authorization request to the token exchange using a dynamic code verifier/challenge so intercepted codes cannot be redeemed.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is a replay attack, and what mechanisms defend against it?',
     'Replaying captured valid network messages/requests to repeat an action; defended using nonces, timestamps with short windows, or one-time tokens', 'Replaying a video file on a loop', 'Re-running unit tests in CI', 'Restoring a database backup',
     'A', 'HARD', 'Attackers resend captured valid packets/requests; nonces, sequence numbers, or expiring timestamps reject duplicates.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is a padding oracle attack in block cipher modes like CBC?',
     'A firewall rule that drops padded packets', 'Exploiting error/timing differences when decrypting malformed block padding to recover plaintext bytes adaptively', 'A brute-force attack on RSA exponents', 'A buffer overflow in a TLS parser',
     'B', 'HARD', 'If a server distinguishes padding errors from other decryption/MAC errors, attackers can deduce plaintext values byte by byte.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'Why is reusing a nonce (IV) with the same key catastrophic in CTR or GCM stream/AEAD modes?',
     'It permanently locks the encryption key', 'XORing two ciphertexts encrypted with the same key and nonce exposes the XOR of their plaintexts and can leak authentication keys in GCM', 'It slows down AES hardware instructions', 'It forces TLS to downgrade to HTTP',
     'B', 'HARD', 'Keystream reuse across messages with the same (key, nonce) breaks confidentiality and can forge/compromise GCM authentication.'),

    ((SELECT id FROM topic WHERE name = 'Cybersecurity Fundamentals'),
     'What is privilege escalation (vertical vs. horizontal)?',
     'Vertical gains higher permission level (e.g., user to admin); horizontal accesses another user''s data/resources at a similar privilege level', 'Vertical scales RAM; horizontal scales CPU cores', 'Vertical encrypts disk; horizontal encrypts network', 'There is no difference',
     'A', 'HARD', 'Vertical escalation elevates privilege tier, whereas horizontal escalation accesses peer-level resources without proper ownership/authorization checks.');