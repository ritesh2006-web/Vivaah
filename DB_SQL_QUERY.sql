CREATE DATABASE wedding_db;
USE wedding_db;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255)
);

CREATE TABLE events (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    title VARCHAR(100),
    date DATE,
    location VARCHAR(100),
    budget DECIMAL(10,2),

    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE vendors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    service_type VARCHAR(100),
    contact VARCHAR(100),
    price DECIMAL(10,2)
);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT,
    vendor_id INT,
    booking_date DATE,

    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
    FOREIGN KEY (vendor_id) REFERENCES vendors(id) ON DELETE CASCADE
);

CREATE TABLE guests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT,
    name VARCHAR(100),
    rsvp_status VARCHAR(50),
    meal_pref VARCHAR(50),

    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE
);

CREATE TABLE tasks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT,
    task_name VARCHAR(100),
    deadline DATE,
    status VARCHAR(50),

    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE
);

CREATE TABLE payments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT,
    amount DECIMAL(10,2),
    status VARCHAR(50),
    payment_date DATE,

    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE
);
ALTER TABLE payments ADD COLUMN description VARCHAR(255) DEFAULT NULL;
INSERT INTO vendors (name, service_type, contact, price) VALUES
-- Catering
('Royal Caterers', 'Food', '9876543210', 200000),
('Taste of India', 'Food', '9876543211', 150000),
('Spice Delight', 'Food', '9876543212', 180000),

-- Decoration
('Dream Decor', 'Decoration', '9876543213', 120000),
('Floral Fantasy', 'Decoration', '9876543214', 100000),
('Grand Wedding Decor', 'Decoration', '9876543215', 140000),

-- Photography
('Lens King Studio', 'Photography', '9876543216', 80000),
('Shaadi Moments', 'Photography', '9876543217', 90000),
('Pixel Perfect', 'Photography', '9876543218', 75000),

-- Music / DJ
('DJ Night Beats', 'Music', '9876543219', 50000),
('Bollywood DJ Crew', 'Music', '9876543220', 60000),

-- Makeup
('Bridal Glow Studio', 'Makeup', '9876543221', 40000),
('Makeover Magic', 'Makeup', '9876543222', 35000),

-- Mehendi
('Mehendi Arts', 'Mehendi', '9876543223', 20000),
('Royal Henna', 'Mehendi', '9876543224', 25000);

CREATE TABLE venues (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  location VARCHAR(100),
  capacity INT,
  price INT
);

INSERT INTO venues (name, location, capacity, price) VALUES
('Royal Palace', 'Delhi', 500, 300000),
('Grand Banquet', 'Mumbai', 300, 200000),
('Beach Resort', 'Goa', 200, 250000),
('Heritage Haveli', 'Jaipur', 400, 280000),
('City Convention Hall', 'Bangalore', 350, 220000);

ALTER TABLE events ADD venue_id INT;
ALTER TABLE events
ADD FOREIGN KEY (venue_id) REFERENCES venues(id);

ALTER TABLE events DROP COLUMN location;

ALTER TABLE events
MODIFY COLUMN venue_id INT NULL;

INSERT INTO venues (name, location, capacity, price) VALUES
('Sunset Garden Lawn', 'Pune', 350, 180000),
('Lakeview Palace', 'Udaipur', 450, 320000),
('Emerald Greens', 'Hyderabad', 300, 210000),
('Golden Orchid Hall', 'Chennai', 250, 170000),
('Skyline Rooftop Venue', 'Delhi', 200, 150000),
('Regal Courtyard', 'Lucknow', 400, 260000),
('Ocean Breeze Resort', 'Kochi', 280, 230000),
('Crystal Ballroom', 'Kolkata', 320, 190000),
('Maple Convention Center', 'Ahmedabad', 370, 240000),
('Silver Oak Banquets', 'Chandigarh', 300, 200000);

INSERT INTO venues (name, location, capacity, price) VALUES
('Mayfair Heritage', 'Bhubaneswar', 350, 180000),
('ITC Royal Bengal', 'Kolkata', 450, 720000);

