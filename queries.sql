
-- ===================================================
-- Project: EventHive
-- Assignment: B8A3
-- Database: PostgreSQL
-- File: queries.sql
-- Description:
-- Complete database setup, sample data, and required queries
-- ===================================================


-- ============================================================
-- PART 1: DATABASE SCHEMA
-- ============================================================


-- ------------------------------------------------------------
-- 1. USERS TABLE
-- ------------------------------------------------------------

CREATE TABLE users (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password TEXT NOT NULL,

    role VARCHAR(20) NOT NULL DEFAULT 'attendee'
        CHECK (role IN ('attendee', 'organizer')),

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);


-- ------------------------------------------------------------
-- 2. EVENTS TABLE
-- ------------------------------------------------------------

CREATE TABLE events (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    category VARCHAR(100) NOT NULL,
    date TIMESTAMPTZ NOT NULL,
    location VARCHAR(255) NOT NULL,

    total_seats INTEGER NOT NULL
        CHECK (total_seats > 0),

    available_seats INTEGER NOT NULL,

    price NUMERIC(10, 2) NOT NULL
        CHECK (price >= 0),

    organizer_id BIGINT NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_events_organizer
        FOREIGN KEY (organizer_id)
        REFERENCES users(id),

    CONSTRAINT chk_available_seats
        CHECK (
            available_seats >= 0
            AND available_seats <= total_seats
        ),

    CONSTRAINT chk_organizer_role
        CHECK (organizer_id > 0)
);


-- ------------------------------------------------------------
-- 3. BOOKINGS TABLE
-- ------------------------------------------------------------

CREATE TABLE bookings (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    event_id BIGINT NOT NULL,
    attendee_id BIGINT NOT NULL,

    tickets_booked INTEGER NOT NULL
        CHECK (tickets_booked >= 1),

    total_price NUMERIC(10, 2) NOT NULL
        CHECK (total_price >= 0),

    status VARCHAR(20) NOT NULL DEFAULT 'confirmed'
        CHECK (status IN ('confirmed', 'cancelled')),

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_bookings_event
        FOREIGN KEY (event_id)
        REFERENCES events(id),

    CONSTRAINT fk_bookings_attendee
        FOREIGN KEY (attendee_id)
        REFERENCES users(id)
);


-- ------------------------------------------------------------
-- 4. AUTOMATIC UPDATED_AT TRIGGER
-- ------------------------------------------------------------

CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER trg_users_updated_at
BEFORE UPDATE ON users
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();


CREATE TRIGGER trg_events_updated_at
BEFORE UPDATE ON events
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();


CREATE TRIGGER trg_bookings_updated_at
BEFORE UPDATE ON bookings
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();


-- ============================================================
-- PART 2: SAMPLE DATA (SEED)
-- ============================================================

BEGIN;

SET LOCAL TIME ZONE 'Asia/Dhaka';


-- ------------------------------------------------------------
-- 1. USERS (5 ROWS)
-- ------------------------------------------------------------

INSERT INTO users (id, name, email, password, role)
OVERRIDING SYSTEM VALUE
VALUES
(1, 'Farah Ahmed', 'farah@example.com',
 '$2y$10$r.R4w8cxfN2s6DvMXL/Kke7.iLPmUeHWwspXppxKuOI/X97vLWkNq', 'organizer'),

(2, 'Sami Khan', 'sami@example.com',
 '$2y$10$llOw4OXGa8o8SyjsPUumwOs5qm1TXhevkuKA5D7v3rxasLuZBF0FG', 'organizer'),

(3, 'Nadia Islam', 'nadia@example.com',
 '$2y$10$jwSUz3GemSwvq0VPFLR5O.DdJiA0UXBh5Lq0py/OXz8jVgjm89J42', 'attendee'),

(4, 'Arif Rahman', 'arif@example.com',
 '$2y$10$ZsYsdQOoi26dCOge9JzlAOUCD9mt7BKJG45rKSAikeDRw1iJJdO7m', 'attendee'),

(5, 'Jui Roy', 'jui@example.com',
 '$2y$10$/0Tos9aGhI5DiD6dbmLFT.9zSxEjQc1LVOSf36gKd19eUXODC7GnS', 'attendee');


-- ------------------------------------------------------------
-- 2. EVENTS (7 ROWS)
-- ------------------------------------------------------------

INSERT INTO events (
    id,
    title,
    description,
    category,
    date,
    location,
    total_seats,
    available_seats,
    price,
    organizer_id
)
OVERRIDING SYSTEM VALUE
VALUES
(101, 'SQL Bootcamp', 'Practice joins and grouping.',
 'tech', '2027-02-12 10:00:00+06', 'Dhaka',
 12, 6, 500.00, 1),

(102, 'Acoustic Night', 'Live acoustic music.',
 'music', '2027-02-08 18:00:00+06', 'Dhaka',
 10, 5, 800.00, 2),

(103, 'Git Workshop', 'Learn Git with a team.',
 'tech', '2027-02-01 09:00:00+06', 'Online',
 20, 20, 0.00, 1),

(104, 'SQL Bootcamp', 'Explore relational databases.',
 'tech', '2027-02-20 10:00:00+06', 'Chattogram',
 6, 0, 350.00, 2),

(105, 'Design Lab', 'Build a design system.',
 'workshop', '2027-02-18 15:00:00+06', 'Khulna',
 25, 25, 350.00, 1),

(106, 'Cloud Basics', 'Learn cloud fundamentals.',
 'tech', '2027-01-31 14:00:00+06', 'Online',
 15, 15, 250.00, 2),

(107, 'Photo Walk', 'Practice outdoor photography.',
 'workshop', '2027-02-14 08:00:00+06', 'Sylhet',
 10, 5, 600.00, 2);


-- ------------------------------------------------------------
-- 3. BOOKINGS (15 ROWS)
-- ------------------------------------------------------------

INSERT INTO bookings (
    id,
    event_id,
    attendee_id,
    tickets_booked,
    total_price,
    status
)
OVERRIDING SYSTEM VALUE
VALUES
(1, 101, 3, 2, 1000.00, 'confirmed'),
(2, 102, 4, 4, 3200.00, 'confirmed'),
(3, 101, 2, 1, 500.00, 'confirmed'),
(4, 104, 3, 1, 300.00, 'confirmed'),
(5, 102, 3, 1, 800.00, 'cancelled'),
(6, 101, 5, 3, 1500.00, 'confirmed'),
(7, 104, 4, 2, 600.00, 'confirmed'),
(8, 102, 1, 1, 800.00, 'confirmed'),
(9, 104, 5, 1, 350.00, 'confirmed'),
(10, 106, 4, 2, 500.00, 'cancelled'),
(11, 104, 3, 2, 700.00, 'confirmed'),
(12, 101, 4, 2, 1000.00, 'cancelled'),
(13, 107, 3, 2, 1200.00, 'confirmed'),
(14, 107, 5, 2, 1200.00, 'confirmed'),
(15, 107, 1, 1, 600.00, 'confirmed');


-- ------------------------------------------------------------
-- 4. RESET IDENTITY SEQUENCES
-- ------------------------------------------------------------

SELECT setval(
    pg_get_serial_sequence('users', 'id'),
    (SELECT MAX(id) FROM users)
);

SELECT setval(
    pg_get_serial_sequence('events', 'id'),
    (SELECT MAX(id) FROM events)
);

SELECT setval(
    pg_get_serial_sequence('bookings', 'id'),
    (SELECT MAX(id) FROM bookings)
);


COMMIT;


-- ============================================================
-- PART 3: REQUIRED SQL QUERIES
-- ============================================================


-- ============================================================
-- QUERY 1: BOOKING HISTORY
--
-- Show every booking, including cancelled bookings.
-- Display attendee name and event title.
-- Use INNER JOIN across users, bookings, and events.
-- Sort by booking ID in ascending order.
-- ============================================================

SELECT
    b.id AS booking_id,
    u.name AS attendee_name,
    e.id AS event_id,
    e.title AS event_title,
    b.tickets_booked,
    b.total_price,
    b.status
FROM bookings AS b
INNER JOIN users AS u
    ON b.attendee_id = u.id
INNER JOIN events AS e
    ON b.event_id = e.id
ORDER BY b.id ASC;


-- ============================================================
-- QUERY 2: EVENTS WITH NO BOOKING HISTORY
--
-- Find events that have never received any booking.
-- Use NOT EXISTS.
-- Cancelled bookings also count as booking history.
-- Sort by event ID in ascending order.
-- ============================================================

SELECT
    e.id AS event_id,
    e.title,
    e.category
FROM events AS e
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings AS b
    WHERE b.event_id = e.id
)
ORDER BY e.id ASC;


-- ============================================================
-- QUERY 3: AVAILABLE TECH EVENTS
--
-- Find tech events with available seats.
-- Include events starting on or after
-- February 1, 2027, at 09:00 AM (Bangladesh time).
-- Sort by event date and event ID in ascending order.
-- ============================================================

SELECT
    e.id AS event_id,
    e.title,
    e.available_seats,
    e.price
FROM events AS e
WHERE
    e.category = 'tech'
    AND e.available_seats > 0
    AND e.date >= TIMESTAMPTZ '2027-02-01 09:00:00+06'
ORDER BY
    e.date ASC,
    e.id ASC;


-- ============================================================
-- QUERY 4: TICKET SALES AND REVENUE
--
-- Show events with more than two confirmed bookings.
-- Calculate confirmed bookings, tickets sold, and revenue.
-- Sort by revenue descending, then event ID ascending.
-- ============================================================

SELECT
    e.id AS event_id,
    e.title,
    COUNT(b.id) AS confirmed_bookings,
    SUM(b.tickets_booked) AS tickets_sold,
    SUM(b.total_price) AS revenue
FROM events AS e
INNER JOIN bookings AS b
    ON e.id = b.event_id
WHERE b.status = 'confirmed'
GROUP BY
    e.id,
    e.title
HAVING COUNT(b.id) > 2
ORDER BY
    revenue DESC,
    e.id ASC;


-- ============================================================
-- END OF EventHive queries.sql
-- ============================================================
