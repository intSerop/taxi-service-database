-- These queries should return zero rows unless a comment says otherwise.
-- They are lightweight integrity checks for the sample database.

-- 1. Every assigned vehicle must belong to the ride's driver and requested category.
SELECT r.id
FROM rides r
JOIN vehicles v ON v.id = r.vehicle_id
WHERE r.vehicle_id IS NOT NULL
  AND (v.driver_id <> r.driver_id OR v.category_id <> r.vehicle_category_id);

-- 2. No passenger should have more than one active ride.
SELECT passenger_id, COUNT(*)
FROM rides
WHERE status IN ('requested', 'searching', 'accepted', 'to_pickup', 'waiting', 'in_progress')
GROUP BY passenger_id
HAVING COUNT(*) > 1;

-- 3. No driver should have more than one active assigned ride.
SELECT driver_id, COUNT(*)
FROM rides
WHERE driver_id IS NOT NULL
  AND status IN ('accepted', 'to_pickup', 'waiting', 'in_progress')
GROUP BY driver_id
HAVING COUNT(*) > 1;

-- 4. Every cancellation should refer to a ride currently marked cancelled.
SELECT c.ride_id, r.status
FROM cancellations c
JOIN rides r ON r.id = c.ride_id
WHERE r.status <> 'cancelled';

-- 5. Every ride should have at least one history record (the initial status).
SELECT r.id
FROM rides r
LEFT JOIN ride_status_history h ON h.ride_id = r.id
WHERE h.id IS NULL;

-- 6. Summary counts to inspect the sample dataset.
SELECT 'passengers' AS entity, COUNT(*) AS row_count FROM passengers
UNION ALL SELECT 'drivers', COUNT(*) FROM drivers
UNION ALL SELECT 'vehicles', COUNT(*) FROM vehicles
UNION ALL SELECT 'rides', COUNT(*) FROM rides
UNION ALL SELECT 'ride_offers', COUNT(*) FROM ride_offers
UNION ALL SELECT 'ride_status_history', COUNT(*) FROM ride_status_history
UNION ALL SELECT 'cancellations', COUNT(*) FROM cancellations
UNION ALL SELECT 'payments', COUNT(*) FROM payments
UNION ALL SELECT 'reviews', COUNT(*) FROM reviews;
