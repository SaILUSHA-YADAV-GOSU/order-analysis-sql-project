INSERT INTO customers VALUES
(101, 'Rahul', 'Bangalore'),
(102, 'Sneha', 'Hyderabad'),
(103, NULL, 'Chennai'),
(104, 'Arjun', 'Bangalore');

INSERT INTO restaurants VALUES
(201, 'Spice Hub', 'Bangalore'),
(202, 'Food Court', 'Hyderabad'),
(203, NULL, 'Chennai'),
(204, 'Tandoori Treats', 'Bangalore');

INSERT INTO orders VALUES
(301, 101, 201, '18:00:00', '18:40:00'),
(302, 102, 202, '19:10:00', '19:45:00'),
(303, 101, 201, '18:00:00', '18:40:00'),
(304, 103, 203, '20:00:00', '20:30:00'),
(305, 104, 204, '21:00:00', '21:30:00');

INSERT INTO deliveries VALUES
(401, 301, '18:55:00', 'Amit'),
(402, 302, '19:40:00', NULL),
(403, 303, '18:20:00', 'Ramesh'),
(404, 304, '20:50:00', NULL),
(405, 305, '21:25:00', 'Suresh');
