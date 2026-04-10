-- create-and-seed.sql
-- Design and seed a table for ONE of the following scenarios:
--
--   A. A restaurant menu
--      Suggested columns: name, cuisine, price, vegetarian, calories, available
--
--   B. A music library
--      Suggested columns: title, artist, genre, year, duration_seconds, streams
--
--   C. A gym class schedule
--      Suggested columns: class_name, instructor, day_of_week, capacity, enrolled, difficulty
--
--   D. A movie collection
--      Suggested columns: title, director, genre, year, runtime_minutes, rating
--
--   E. A bookstore inventory
--      Suggested columns: title, author, genre, price, pages, in_stock
--
-- Requirements:
--   [ ] Creates a new database with an appropriate name
--   [ ] Connects to the database after creating it
--   [ ] Creates a new table with an appropriate name
--   [ ] The seed file can be executed multiple times without causing errors related to the database and/or table already existing
--   [ ] The table has a primary key column with unique, auto-generated, and sequential values
--   [ ] The table has at least 5 additional columns beyond the primary key
--   [ ] The table has at least 3 different data types used
--   [ ] The table has at least one `NOT NULL` constraint
--   [ ] The table has at least one `DEFAULT` value
--   [ ] The table has at least one `UNIQUE` constraint
--   [ ] The table has at least 8 rows of seed data inserted

-- ============================================================
-- Step 1: Create the database
-- ============================================================

CREATE DATABASE gym_schedule_db;





-- ============================================================
-- Step 2: Create the table
-- ============================================================


CREATE TABLE classes (
    id SERIAL PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL,
    instructor VARCHAR(100) NOT NULL,
    day_of_week VARCHAR(20) NOT NULL,
    capacity INTEGER NOT NULL,
    enrolled INTEGER DEFAULT 0,
    difficulty VARCHAR(20),
    UNIQUE(class_name, instructor, day_of_week)
);


-- ============================================================
-- Step 3: Insert seed data (at least 8 rows)
-- ============================================================

INSERT INTO classes (class_name, instructor, day_of_week, capacity, enrolled, difficulty)
VALUES
('Yoga Flow', 'Sarah Lee', 'Monday', 20, 18, 'Beginner'),
('HIIT Blast', 'Mike Johnson', 'Tuesday', 25, 25, 'Advanced'),
('Spin Class', 'Emily Davis', 'Wednesday', 15, 12, 'Intermediate'),
('Pilates Core', 'John Smith', 'Thursday', 18, 15, 'Beginner'),
('Boxing Basics', 'Chris Brown', 'Friday', 20, 20, 'Intermediate'),
('Zumba Dance', 'Laura Martinez', 'Saturday', 30, 28, 'Beginner'),
('Strength Training', 'David Wilson', 'Sunday', 22, 19, 'Advanced'),
('CrossFit', 'Mike Johnson', 'Monday', 20, 20, 'Advanced');