-- Sample data for the taxi service database.
BEGIN;

INSERT INTO passengers (id, name, phone_number, email) VALUES
(1, 'Aida Karimova', '+996700111111', 'aida@example.com'),
(2, 'Nurlan Asanov', '+996700222222', 'nurlan@example.com'),
(3, 'Mira Sadykova', '+996700333333', NULL);

INSERT INTO drivers (id, name, phone_number, email, license_number) VALUES
(1, 'Bek Turgunov', '+996555111111', 'bek@example.com', 'DL-KG-1001'),
(2, 'Azamat Ismailov', '+996555222222', NULL, 'DL-KG-1002');

INSERT INTO administrators (id, name, phone_number, email) VALUES
(1, 'Project Administrator', '+996312000000', 'admin@example.com');

INSERT INTO vehicle_categories (id, name, base_fare) VALUES
(1, 'Standard', 150.00),
(2, 'Comfort', 250.00),
(3, 'Business', 400.00);

INSERT INTO vehicles
(id, driver_id, category_id, model, color, plate_number, is_active) VALUES
(1, 1, 1, 'Toyota Prius', 'Silver', '01KG101ABC', TRUE),
(2, 1, 2, 'Toyota Camry', 'Black', '01KG102ABC', TRUE),
(3, 2, 1, 'Honda Fit', 'Blue', '01KG201ABC', TRUE);

INSERT INTO cancellation_categories
(id, name, available_to, comment_required, fee, is_active) VALUES
(1, 'Passenger changed plans', 'passenger', FALSE, 0.00, TRUE),
(2, 'Passenger no-show', 'driver', FALSE, 150.00, TRUE),
(3, 'Driver unavailable', 'driver', TRUE, 0.00, TRUE),
(4, 'Other', 'both', TRUE, 0.00, TRUE);

-- Ride 1: completed ride.
INSERT INTO rides
(id, passenger_id, driver_id, vehicle_id, vehicle_category_id,
 pickup_address, destination_address, total_cost, status)
VALUES
(1, 1, 1, 1, 1, 'Ala-Too Square', 'Osh Bazaar', 450.00, 'completed');

-- Ride 2: cancelled before a driver was assigned.
INSERT INTO rides
(id, passenger_id, driver_id, vehicle_id, vehicle_category_id,
 pickup_address, destination_address, total_cost, status)
VALUES
(2, 2, NULL, NULL, 2, 'Manas Airport', 'City Centre', 0.00, 'cancelled');

-- Ride 3: currently in progress.
INSERT INTO rides
(id, passenger_id, driver_id, vehicle_id, vehicle_category_id,
 pickup_address, destination_address, total_cost, status)
VALUES
(3, 3, 2, 3, 1, 'Bishkek Park', 'Dordoi Plaza', 350.00, 'in_progress');

-- Ride 4: ended early.
INSERT INTO rides
(id, passenger_id, driver_id, vehicle_id, vehicle_category_id,
 pickup_address, destination_address, total_cost, status)
VALUES
(4, 1, 1, 2, 2, 'Philharmonia', 'Victory Square', 600.00, 'ended_early');

INSERT INTO ride_offers (ride_id, driver_id, status, responded_at) VALUES
(1, 1, 'accepted', CURRENT_TIMESTAMP - INTERVAL '2 days'),
(2, 1, 'rejected', CURRENT_TIMESTAMP - INTERVAL '1 day'),
(3, 2, 'accepted', CURRENT_TIMESTAMP - INTERVAL '1 hour'),
(4, 1, 'accepted', CURRENT_TIMESTAMP - INTERVAL '3 days');

-- The trigger fills category_name and fee_amount from the selected category.
INSERT INTO cancellations
(ride_id, cancelled_by, category_id, comment)
VALUES
(2, 'passenger', 1, NULL);

INSERT INTO payments (ride_id, total_amount, status, payment_method, paid_at) VALUES
(1, 450.00, 'paid', 'card', CURRENT_TIMESTAMP - INTERVAL '2 days'),
(4, 600.00, 'pending', NULL, NULL);

INSERT INTO reviews (ride_id, rating, comment) VALUES
(1, 4.5, 'Friendly driver and a comfortable ride.');

-- Keep identity sequences above the manually inserted sample IDs.
SELECT setval(pg_get_serial_sequence('passengers', 'id'), (SELECT MAX(id) FROM passengers));
SELECT setval(pg_get_serial_sequence('drivers', 'id'), (SELECT MAX(id) FROM drivers));
SELECT setval(pg_get_serial_sequence('administrators', 'id'), (SELECT MAX(id) FROM administrators));
SELECT setval(pg_get_serial_sequence('vehicle_categories', 'id'), (SELECT MAX(id) FROM vehicle_categories));
SELECT setval(pg_get_serial_sequence('vehicles', 'id'), (SELECT MAX(id) FROM vehicles));
SELECT setval(pg_get_serial_sequence('cancellation_categories', 'id'), (SELECT MAX(id) FROM cancellation_categories));
SELECT setval(pg_get_serial_sequence('rides', 'id'), (SELECT MAX(id) FROM rides));
SELECT setval(pg_get_serial_sequence('ride_status_history', 'id'), (SELECT MAX(id) FROM ride_status_history));

COMMIT;
