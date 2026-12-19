# EventHive – Event Management Database

## Project Overview

EventHive is a simple event management database built with PostgreSQL.

It stores information about users, events, and ticket bookings.

Users can organize events, and attendees can book tickets for different events.

This project demonstrates basic SQL concepts such as JOIN, NOT EXISTS, WHERE, GROUP BY, and HAVING.

---

## 🔗 Important Links

| Resource              | Description                                                                                      |
| --------------------- | ------------------------------------------------------------------------------------------------ |
| **GitHub Repository** | [Event Hive Database – Assignment 3](https://github.com/RaselKazi/eventhive-database)            |
| **ERD Diagram**       | [View Event Hive Database ERD](https://drawsql.app/teams/rasel-kazi/diagrams/eventhive-database) |
| **Viva Video**        | [Watch Viva Presentation](https://eventhive-api-black.vercel.app/)                               |

## Design Considerations

- The database has three tables: `users`, `events`, and `bookings`.
- A user can create multiple events.
- A user can book tickets for multiple events.
- An event can have multiple bookings.
- The `bookings` table connects users and events.
- Users can have two roles: `attendee` or `organizer`.
- Bookings can have two statuses: `confirmed` or `cancelled`.
- Email addresses must be unique.
- Ticket prices and booking amounts cannot be negative.
- Ticket quantity must be greater than zero.
- Available seats cannot exceed total seats.
- Passwords are stored as hashed values.
- Each table has `created_at` and `updated_at` columns.
- A PostgreSQL trigger automatically updates `updated_at` when a record changes.

---

## Database Tables

### 1. Users Table

Stores information about event organizers and attendees.

**Columns:**

- `id` – Unique user ID.
- `name` – User's name.
- `email` – User's email address.
- `password` – Hashed password.
- `role` – User role (attendee or organizer).
- `created_at` – Account creation time.
- `updated_at` – Last update time.

### 2. Events Table

Stores information about events created by organizers.

**Columns:**

- `id` – Unique event ID.
- `title` – Event name.
- `description` – Event details.
- `category` – Event category.
- `date` – Event date and time.
- `location` – Event location.
- `total_seats` – Total available seats.
- `available_seats` – Remaining seats.
- `price` – Ticket price.
- `organizer_id` – ID of the event organizer.
- `created_at` – Event creation time.
- `updated_at` – Last update time.

### 3. Bookings Table

Stores ticket booking information.

**Columns:**

- `id` – Unique booking ID.
- `event_id` – ID of the booked event.
- `attendee_id` – ID of the attendee.
- `tickets_booked` – Number of tickets booked.
- `total_price` – Total booking amount.
- `status` – Booking status (confirmed or cancelled).
- `created_at` – Booking creation time.
- `updated_at` – Last update time.

---

## Table Relationships

| Relationship            | Meaning                                                                 |
| ----------------------- | ----------------------------------------------------------------------- |
| Users → Events (1:N)    | One user can create many events.                                        |
| Users → Bookings (1:N)  | One user can make many bookings.                                        |
| Events → Bookings (1:N) | One event can have many bookings.                                       |
| Users ↔ Events (M:N)    | Users can book multiple events, and events can have multiple attendees. |

The `bookings` table connects users and events.

---

## ER Diagram

The ER diagram shows the three database tables and how they are connected.

[EventHive Entity Relationship Diagram](https://drawsql.app/teams/rasel-kazi/diagrams/eventhive-database)

---

## SQL Queries Explanation

All four required queries are available in the `queries.sql` file.

### Query 1: INNER JOIN

**Purpose:** Show booking details with attendee names and event information.

**How it works:**

- JOIN connects the `bookings`, `users`, and `events` tables.
- It shows attendee names, event titles, ticket quantities, prices, and booking statuses.
- ORDER BY sorts the results.

### Query 2: NOT EXISTS

**Purpose:** Find events that have no bookings.

**How it works:**

- Checks each event against the `bookings` table.
- NOT EXISTS checks whether a booking exists.
- Returns only events without any bookings.

### Query 3: WHERE

**Purpose:** Find upcoming technology events with available seats.

**How it works:**

- WHERE filters the events.
- Finds events in the technology category.
- Checks that available seats are greater than zero.
- Finds events scheduled on or after the given date.
- ORDER BY sorts the results.

### Query 4: GROUP BY and HAVING

**Purpose:** Calculate ticket sales and revenue for events with more than two confirmed bookings.

**How it works:**

- JOIN connects bookings with events.
- WHERE selects only confirmed bookings.
- GROUP BY groups bookings by event.
- COUNT() counts the bookings.
- SUM() calculates tickets sold and total revenue.
- HAVING selects events with more than two bookings.
- ORDER BY sorts the final results.

---

## Key Features

- Three related database tables.
- Primary keys and foreign keys.
- One-to-many and many-to-many relationships.
- Data validation using database constraints.
- Automatic `updated_at` using a PostgreSQL trigger.
- INNER JOIN to get related information.
- NOT EXISTS to find events without bookings.
- WHERE to filter events.
- GROUP BY and HAVING to calculate reports.
- COUNT() and SUM() for booking and revenue calculations.

**Tested with sample data:**

- 5 Users
- 7 Events
- 15 Bookings

---

## Viva Video

**Video Submission Link:**

[Paste your Google Drive or YouTube video link here]

Make sure the video is accessible to anyone with the link.

---

## Conclusion

EventHive is a simple event management database built using PostgreSQL.

It manages users, events, and ticket bookings through three related tables.

This project helped demonstrate important SQL concepts, database relationships, constraints, and data management.
