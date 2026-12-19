
-- ==============================================
-- Project: EventHive
-- Assignment: B8A3
-- Database: PostgreSQL
-- File: queries.sql
-- Description:
-- Complete database setup and required queries
-- ==============================================



-- =================================================
-- QUERY 1: BOOKING HISTORY
--
-- Show every booking, including cancelled bookings.
-- Display attendee name and event title.
-- Use INNER JOIN across users, bookings, and events.
-- Sort by booking ID in ascending order.
-- ==================================================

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


-- ===================================================
-- QUERY 2: EVENTS WITH NO BOOKING HISTORY
--
-- Find events that have never received any booking.
-- Use NOT EXISTS.
-- Cancelled bookings also count as booking history.
-- Sort by event ID in ascending order.
-- ====================================================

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


-- ======================================================
-- QUERY 3: AVAILABLE TECH EVENTS
--
-- Find tech events with available seats.
-- Include events starting on or after
-- February 1, 2027, at 09:00 AM (Bangladesh time).
-- Sort by event date and event ID in ascending order.
-- ======================================================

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


-- ======================================================
-- QUERY 4: TICKET SALES AND REVENUE
--
-- Show events with more than two confirmed bookings.
-- Calculate confirmed bookings, tickets sold, and revenue.
-- Sort by revenue descending, then event ID ascending.
-- ===================================================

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


-- =========================================
-- END OF EventHive queries.sql
-- =========================================
