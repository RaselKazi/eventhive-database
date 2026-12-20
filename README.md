# EventHive – Event Management Database

A relational event management database built with **PostgreSQL**, designed to manage users, event creation, and ticket bookings through structured relationships, database constraints, and SQL queries.

## Project Overview

EventHive is a relational database project that models the core operations of an event management platform.

It provides a structured data model for managing event organizers, attendees, events, and ticket bookings. The database establishes relationships between users and events while maintaining data integrity through primary keys, foreign keys, validation constraints, and automated timestamp management.

This project demonstrates essential SQL concepts, including `INNER JOIN`, `NOT EXISTS`, `WHERE`, `GROUP BY`, `HAVING`, and aggregate functions.

## Project Resources

| Resource              | Description                                                                                           |
| --------------------- | ----------------------------------------------------------------------------------------------------- |
| **GitHub Repository** | [EventHive – Database Assignment 3](https://github.com/RaselKazi/eventhive-database)                  |
| **ER Diagram**        | [Explore the Database Schema](https://drawsql.app/teams/rasel-kazi/diagrams/eventhive-database)       |
| **Viva Presentation** | [View Project Presentation](https://drive.google.com/drive/folders/1pUBUPFBaVFG6wUYywobMdQ2LaaE1e-o9) |

## Database Architecture

EventHive follows a relational database architecture consisting of three interconnected tables.

### Entity Overview

| Entity     | Responsibility                                                    |
| ---------- | ----------------------------------------------------------------- |
| `users`    | Stores attendee and organizer information.                        |
| `events`   | Stores event details, scheduling, pricing, and seat availability. |
| `bookings` | Manages ticket reservations and booking information.              |

### Design Considerations

- **User Roles:** Supports two roles: `attendee` and `organizer`.
- **Event Ownership:** Each event is associated with an organizer.
- **Ticket Reservations:** Attendees can book tickets for multiple events.
- **Booking Status:** Supports `confirmed` and `cancelled` booking statuses.
- **Data Integrity:** Enforces primary keys, foreign keys, unique constraints, and validation rules.
- **Email Uniqueness:** Prevents duplicate email addresses.
- **Price Validation:** Prevents negative ticket prices and booking amounts.
- **Ticket Validation:** Ensures ticket quantities are greater than zero.
- **Seat Management:** Ensures available seats do not exceed total seats.
- **Password Security:** Stores hashed passwords instead of plain-text passwords.
- **Timestamp Management:** Maintains `created_at` and `updated_at` fields across all tables.
- **Automated Updates:** Uses a PostgreSQL trigger to automatically update `updated_at` whenever a record is modified.

## Database Schema

### 1. Users

Stores account information for event organizers and attendees.

| Column       | Description                                    |
| ------------ | ---------------------------------------------- |
| `id`         | Unique identifier for each user (Primary Key). |
| `name`       | User's full name.                              |
| `email`      | Unique email address.                          |
| `password`   | Hashed user password.                          |
| `role`       | Account role: `attendee` or `organizer`.       |
| `created_at` | Account creation timestamp.                    |
| `updated_at` | Last modification timestamp.                   |

### 2. Events

Stores event information, including scheduling, location, pricing, and seat availability.

| Column            | Description                                     |
| ----------------- | ----------------------------------------------- |
| `id`              | Unique identifier for each event (Primary Key). |
| `title`           | Event title.                                    |
| `description`     | Detailed event description.                     |
| `category`        | Event category.                                 |
| `date`            | Scheduled event date and time.                  |
| `location`        | Event venue or location.                        |
| `total_seats`     | Total seating capacity.                         |
| `available_seats` | Number of remaining seats.                      |
| `price`           | Price per ticket.                               |
| `organizer_id`    | Reference to the event organizer (Foreign Key). |
| `created_at`      | Event creation timestamp.                       |
| `updated_at`      | Last modification timestamp.                    |

### 3. Bookings

Stores ticket reservation records and connects attendees with events.

| Column           | Description                                       |
| ---------------- | ------------------------------------------------- |
| `id`             | Unique identifier for each booking (Primary Key). |
| `event_id`       | Reference to the booked event (Foreign Key).      |
| `attendee_id`    | Reference to the attendee (Foreign Key).          |
| `tickets_booked` | Number of tickets reserved.                       |
| `total_price`    | Total booking amount.                             |
| `status`         | Booking status: `confirmed` or `cancelled`.       |
| `created_at`     | Booking creation timestamp.                       |
| `updated_at`     | Last modification timestamp.                      |

## Entity Relationships

The database establishes the following relationships:

| Relationship      | Cardinality        | Description                                                                 |
| ----------------- | ------------------ | --------------------------------------------------------------------------- |
| Users → Events    | One-to-Many (1:N)  | One organizer can create multiple events.                                   |
| Users → Bookings  | One-to-Many (1:N)  | One attendee can create multiple bookings.                                  |
| Events → Bookings | One-to-Many (1:N)  | One event can have multiple bookings.                                       |
| Users ↔ Events    | Many-to-Many (M:N) | Attendees can book multiple events, and events can have multiple attendees. |

The `bookings` table serves as the junction table between `users` and `events`, implementing the many-to-many relationship.

## Entity Relationship Diagram (ERD)

The following ER diagram illustrates the database structure, entities, attributes, primary keys, foreign keys, and relationships.

**[View EventHive Database ERD](https://drawsql.app/teams/rasel-kazi/diagrams/eventhive-database)**

## SQL Implementation & Query Analysis

All four required SQL queries are documented in the `queries.sql` file.

### Query 1: INNER JOIN

**Objective:** Retrieve booking information along with attendee details and associated event information.

**Implementation:**

- Joins the `bookings`, `users`, and `events` tables.
- Retrieves attendee names, event titles, ticket quantities, prices, and booking statuses.
- Uses `ORDER BY` to organize the result set.

### Query 2: NOT EXISTS

**Objective:** Identify events that have no associated bookings.

**Implementation:**

- Evaluates each event against the `bookings` table.
- Uses a correlated subquery with `NOT EXISTS`.
- Returns only events for which no matching booking record exists.

### Query 3: WHERE

**Objective:** Retrieve upcoming technology events that have available seats.

**Implementation:**

- Uses `WHERE` to filter individual event records.
- Filters events by the `technology` category.
- Ensures `available_seats` is greater than zero.
- Selects events scheduled on or after the specified date.
- Uses `ORDER BY` to sort the results.

### Query 4: GROUP BY and HAVING

**Objective:** Generate event-level ticket sales and revenue reports for events with more than two confirmed bookings.

**Implementation:**

- Joins `bookings` with `events` to retrieve event information.
- Uses `WHERE` to include only confirmed bookings.
- Groups records by event using `GROUP BY`.
- Uses `COUNT()` to calculate the number of confirmed bookings.
- Uses `SUM()` to calculate total tickets sold and revenue.
- Applies `HAVING` to filter events with more than two confirmed bookings.
- Uses `ORDER BY` to organize the aggregated results.

## Key Technical Highlights

- Relational database design with three interconnected entities.
- Primary key and foreign key implementation.
- One-to-many and many-to-many relationship modeling.
- Data integrity enforcement through database constraints.
- Unique email validation.
- Non-negative price and amount validation.
- Ticket quantity and seat availability validation.
- Automated timestamp management using PostgreSQL triggers.
- Multi-table data retrieval using `INNER JOIN`.
- Subquery-based filtering using `NOT EXISTS`.
- Conditional filtering using `WHERE`.
- Data aggregation using `GROUP BY` and `HAVING`.
- Aggregate calculations using `COUNT()` and `SUM()`.

## Viva Presentation

**Project Presentation:** [Watch EventHive Viva Presentation](https://eventhive-api-black.vercel.app/)

The presentation demonstrates the database structure, design decisions, and SQL query implementations.

## Conclusion

EventHive demonstrates the practical application of relational database design and SQL in an event management scenario.

Through three interconnected tables, the project models user accounts, event management, and ticket reservations while maintaining data consistency and referential integrity.

It also provides practical experience with relational modeling, database constraints, PostgreSQL triggers, joins, subqueries, filtering, and aggregate queries.

**Technology:** PostgreSQL · SQL · Relational Database Design
