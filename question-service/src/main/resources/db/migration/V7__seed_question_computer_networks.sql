INSERT INTO question
(topic_id, question_text, option_a, option_b, option_c, option_d,
 correct_option, difficulty, explanation)
VALUES
    -- EASY (10)
    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'How many layers are in the standard OSI networking model?',
     '4', '5', '7', '8',
     'C', 'EASY', 'The OSI reference model consists of 7 layers from Physical (Layer 1) to Application (Layer 7).'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'Which protocol translates human-readable domain names into IP addresses?',
     'DHCP', 'DNS', 'ARP', 'SMTP',
     'B', 'EASY', 'The Domain Name System (DNS) resolves domain names such as example.com to IP addresses.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'At which OSI layer do routers primarily operate to forward packets between networks?',
     'Physical Layer (Layer 1)', 'Data Link Layer (Layer 2)', 'Network Layer (Layer 3)', 'Transport Layer (Layer 4)',
     'C', 'EASY', 'Routers inspect Layer 3 logical IP addresses to route packets across different networks.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'Which transport protocol is connection-oriented and provides reliable, ordered delivery?',
     'UDP', 'TCP', 'ICMP', 'IGMP',
     'B', 'EASY', 'Transmission Control Protocol (TCP) establishes connections, acknowledges segments, and retransmits lost data.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'What is the default port number for unencrypted HTTP traffic?',
     '21', '22', '80', '443',
     'C', 'EASY', 'HTTP uses TCP port 80 by default, while HTTPS uses port 443.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'Which protocol maps a known IPv4 address to a physical MAC address on a local network?',
     'ARP', 'RARP', 'FTP', 'SNMP',
     'A', 'EASY', 'Address Resolution Protocol (ARP) discovers the MAC address corresponding to an IPv4 address on a LAN.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'How many bits are in an IPv4 address?',
     '16', '32', '64', '128',
     'B', 'EASY', 'IPv4 addresses are 32 bits long, typically written as four decimal octets.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'Which device operates primarily at Layer 2 (Data Link Layer) using MAC address tables to forward frames?',
     'Repeater', 'Switch', 'Gateway', 'Load Balancer',
     'B', 'EASY', 'A network switch learns MAC addresses per port and forwards frames to the destination port.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'Which protocol automatically assigns IP addresses and network configuration to hosts on a network?',
     'DNS', 'DHCP', 'SSH', 'TLS',
     'B', 'EASY', 'Dynamic Host Configuration Protocol (DHCP) leases IP addresses, subnet masks, and gateways dynamically.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'Which transport protocol favors low latency and low overhead without guaranteeing delivery or ordering?',
     'TCP', 'UDP', 'HTTP', 'BGP',
     'B', 'EASY', 'User Datagram Protocol (UDP) is connectionless and best-effort, suited for real-time media or DNS.'),

    -- MEDIUM (10)
    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'What are the three steps of the TCP connection establishment handshake?',
     'SYN, ACK, FIN', 'SYN, SYN-ACK, ACK', 'HELLO, OFFER, REQUEST', 'INIT, COOKIE, HEARTBEAT',
     'B', 'MEDIUM', 'TCP opens a connection via SYN from client, SYN-ACK from server, and ACK from client.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'How many usable host IP addresses exist in a /28 IPv4 subnet?',
     '14', '16', '30', '32',
     'A', 'MEDIUM', 'A /28 leaves 4 host bits (2^4 = 16 total addresses), minus network and broadcast addresses = 14 usable hosts.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'What is the main difference between TCP flow control and TCP congestion control?',
     'Flow control protects the receiver''s buffer; congestion control protects the network from overload', 'Flow control uses UDP; congestion control uses ICMP', 'There is no difference', 'Congestion control only runs on routers',
     'A', 'MEDIUM', 'Flow control uses the advertised receive window to prevent overwhelming the receiver, while congestion control adapts to network capacity.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'Which routing protocol is used between Autonomous Systems (ASes) across the public Internet?',
     'OSPF', 'RIP', 'BGP', 'EIGRP',
     'C', 'MEDIUM', 'Border Gateway Protocol (BGP) is the exterior gateway protocol that exchanges reachability routes between ASes.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'What does TLS provide on top of TCP for HTTPS?',
     'IP address translation', 'Encryption, data integrity, and server/client authentication', 'MAC address learning', 'Packet fragmentation',
     'B', 'MEDIUM', 'Transport Layer Security (TLS) encrypts traffic, verifies authenticity via certificates, and detects tampering.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'What is the purpose of a subnet mask in IPv4 networking?',
     'Encrypting packet payloads', 'Separating the network prefix bits from the host identifier bits', 'Converting IPv6 to MAC addresses', 'Assigning TCP ports',
     'B', 'MEDIUM', 'A subnet mask identifies which portion of an IPv4 address denotes the subnet and which denotes the host.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'Which HTTP status code family indicates a client error (such as 404 Not Found)?',
     '2xx', '3xx', '4xx', '5xx',
     'C', 'MEDIUM', '4xx status codes indicate that the client request has invalid syntax or cannot be fulfilled as sent.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'How many bits are in an IPv6 address?',
     '32', '64', '128', '256',
     'C', 'MEDIUM', 'IPv6 uses 128-bit addresses, vastly expanding address space compared to 32-bit IPv4.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'Which protocol is commonly used by network diagnostic tools like ping to send echo requests and replies?',
     'ICMP', 'ARP', 'FTP', 'NTP',
     'A', 'MEDIUM', 'Internet Control Message Protocol (ICMP) carries control and error messages, including ping echo requests/replies.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'What does Network Address Translation (NAT) do at a gateway router?',
     'Rewrites source/destination IP addresses and ports between private and public networks', 'Compresses DNS records', 'Encrypts Ethernet frames', 'Replaces routing tables with static files',
     'A', 'MEDIUM', 'NAT translates private IP addresses (often with port mapping, NAPT) to a public IP for external traffic.'),

    -- HARD (10)
    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'Why does TCP enter the TIME_WAIT state after closing a connection?',
     'To keep the socket open for future logins', 'To handle delayed duplicate packets from the old connection and ensure the final ACK arrived', 'To negotiate TLS cipher suites', 'To refresh DHCP leases',
     'B', 'HARD', 'TIME_WAIT lasts 2*MSL so stray delayed segments from the closed connection are not misattributed to a new connection.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'What does TCP slow start do when a connection begins or experiences a timeout?',
     'Halves the congestion window permanently', 'Increases the congestion window exponentially (roughly doubling per RTT) until reaching ssthresh', 'Sets congestion window to 1 byte forever', 'Disables acknowledgments',
     'B', 'HARD', 'Slow start grows cwnd by 1 MSS per ACK (doubling per RTT) until ssthresh is reached.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'What is the count-to-infinity problem associated with?',
     'Link-state routing (OSPF)', 'Distance-vector routing protocols', 'TCP three-way handshake', 'DNS recursive resolution',
     'B', 'HARD', 'Distance-vector protocols can slowly increment hop counts around a loop when a route becomes unreachable.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'Which HTTP version introduced multiplexing over a single TCP connection to eliminate head-of-line blocking at the HTTP layer?',
     'HTTP/1.0', 'HTTP/1.1', 'HTTP/2', 'HTTP/0.9',
     'C', 'HARD', 'HTTP/2 multiplexes concurrent streams over one TCP connection, though TCP packet loss can still stall all streams.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'How does HTTP/3 address TCP-level head-of-line blocking?',
     'By running over QUIC on top of UDP with independent stream flow control', 'By using multiple separate HTTP/1.1 connections per image', 'By removing TLS encryption', 'By disabling congestion control',
     'A', 'HARD', 'HTTP/3 uses QUIC over UDP so a lost packet in one stream does not block independent streams.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'In OSPF (Open Shortest Path First), which algorithm do routers run on their link-state database to compute shortest paths?',
     'Bellman-Ford', 'Dijkstra''s shortest-path-first', 'Kruskal''s MST', 'Flood-and-prune',
     'B', 'HARD', 'Each OSPF router builds a link-state database and runs Dijkstra''s algorithm to construct its shortest-path tree.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'What is the purpose of TCP Selective Acknowledgment (SACK)?',
     'To skip encryption on large files', 'To let the receiver inform the sender of specific non-contiguous blocks received so only missing segments are retransmitted', 'To reduce IP header size to 0 bytes', 'To bypass firewall rules',
     'B', 'HARD', 'SACK avoids unnecessary retransmission of already-received out-of-order segments after packet loss.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'What is a BGP route flap?',
     'A router physically disconnecting from power', 'Repeatedly withdrawing and re-advertising a route in short intervals, causing routing instability', 'Converting an IPv4 prefix into IPv6', 'Caching a DNS A record',
     'B', 'HARD', 'Route flapping occurs when a link or route repeatedly oscillates up and down, propagating churn across peers.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'What does the TTL (Time to Live) / Hop Limit field in an IP packet prevent?',
     'Packets from crossing subnets', 'Packets from looping endlessly in the network if a routing loop occurs', 'TCP sequence number wraparound', 'DNS cache poisoning',
     'B', 'HARD', 'Each router decrements TTL by 1 and drops the packet with an ICMP Time Exceeded message if it reaches 0.'),

    ((SELECT id FROM topic WHERE name = 'Computer Networks'),
     'Why is SYN flood a denial-of-service risk, and how do SYN cookies mitigate it?',
     'It exhausts half-open connection state; SYN cookies encode state in the initial sequence number without allocating state before ACK', 'It fills disk space with logs; SYN cookies compress logs', 'It spoofs MAC addresses; SYN cookies lock ARP tables', 'It floods UDP port 53; SYN cookies block DNS',
     'A', 'HARD', 'SYN cookies avoid storing per-half-open-connection state in memory until a valid ACK completes the handshake.');