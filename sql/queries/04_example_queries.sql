-- 1. List all passengers and their historical rides.
SELECT p.name AS passenger, r.id AS ride_id, r.status, r.created_at
FROM passengers p
LEFT JOIN rides r ON r.passenger_id = p.id
ORDER BY p.id, r.id;

-- 2. List rides with passenger, driver, and vehicle details.
SELECT
    r.id AS ride_id,
    p.name AS passenger,
    d.name AS driver,
    v.model AS vehicle,
    vc.name AS requested_category,
    r.status
FROM rides r
JOIN passengers p ON p.id = r.passenger_id
LEFT JOIN drivers d ON d.id = r.driver_id
LEFT JOIN vehicles v ON v.id = r.vehicle_id
JOIN vehicle_categories vc ON vc.id = r.vehicle_category_id
ORDER BY r.id;

-- 3. Count rides by status.
SELECT status, COUNT(*) AS ride_count
FROM rides
GROUP BY status
ORDER BY ride_count DESC;

-- 4. Total recorded ride cost by passenger.
SELECT p.name, COALESCE(SUM(r.total_cost), 0) AS total_recorded_cost
FROM passengers p
LEFT JOIN rides r ON r.passenger_id = p.id
GROUP BY p.id, p.name
ORDER BY total_recorded_cost DESC;

-- 5. Drivers and the number of rides assigned to them.
SELECT d.name, COUNT(r.id) AS assigned_rides
FROM drivers d
LEFT JOIN rides r ON r.driver_id = d.id
GROUP BY d.id, d.name
ORDER BY assigned_rides DESC;

-- 6. Drivers with more than one registered vehicle.
SELECT d.name, COUNT(v.id) AS vehicle_count
FROM drivers d
JOIN vehicles v ON v.driver_id = d.id
GROUP BY d.id, d.name
HAVING COUNT(v.id) > 1;

-- 7. List rejected and expired offers.
SELECT ro.ride_id, d.name AS driver, ro.status, ro.offered_at, ro.responded_at
FROM ride_offers ro
JOIN drivers d ON d.id = ro.driver_id
WHERE ro.status IN ('rejected', 'expired')
ORDER BY ro.offered_at DESC;

-- 8. Revenue represented by paid payment records.
SELECT
    payment_method,
    COUNT(*) AS payment_count,
    SUM(total_amount) AS paid_total
FROM payments
WHERE status = 'paid'
GROUP BY payment_method
ORDER BY paid_total DESC;

-- 9. Average review rating per driver.
SELECT d.name, ROUND(AVG(rv.rating), 2) AS average_rating, COUNT(*) AS review_count
FROM drivers d
JOIN rides r ON r.driver_id = d.id
JOIN reviews rv ON rv.ride_id = r.id
GROUP BY d.id, d.name
ORDER BY average_rating DESC NULLS LAST;

-- 10. Cancellation records with the category snapshot.
SELECT
    c.ride_id,
    c.cancelled_by,
    c.category_name,
    c.comment,
    c.fee_amount,
    c.cancelled_at
FROM cancellations c
ORDER BY c.cancelled_at DESC;

-- 11. Ride status history for one ride (change the ride ID as needed).
SELECT ride_id, status, changed_at
FROM ride_status_history
WHERE ride_id = 1
ORDER BY changed_at, id;

-- 12. Use the reporting views.
SELECT * FROM v_driver_ride_summary ORDER BY driver_id;
SELECT * FROM v_ride_payment_status ORDER BY ride_id;
SELECT * FROM v_category_usage ORDER BY category_id;
