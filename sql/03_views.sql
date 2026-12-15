-- Reusable views for common reports.

CREATE OR REPLACE VIEW v_driver_ride_summary AS
SELECT
    d.id AS driver_id,
    d.name AS driver_name,
    COUNT(r.id) FILTER (WHERE r.status = 'completed') AS completed_rides,
    COUNT(r.id) FILTER (WHERE r.status = 'cancelled') AS cancelled_rides,
    COUNT(r.id) FILTER (WHERE r.status = 'ended_early') AS ended_early_rides
FROM drivers d
LEFT JOIN rides r ON r.driver_id = d.id
GROUP BY d.id, d.name;

CREATE OR REPLACE VIEW v_ride_payment_status AS
SELECT
    r.id AS ride_id,
    r.status AS ride_status,
    r.total_cost AS ride_recorded_cost,
    p.status AS payment_status,
    p.total_amount AS payment_amount,
    p.payment_method,
    p.paid_at
FROM rides r
LEFT JOIN payments p ON p.ride_id = r.id;

CREATE OR REPLACE VIEW v_category_usage AS
SELECT
    vc.id AS category_id,
    vc.name AS category_name,
    COUNT(r.id) AS ride_count,
    COALESCE(AVG(r.total_cost), 0)::NUMERIC(10,2) AS average_recorded_cost
FROM vehicle_categories vc
LEFT JOIN rides r ON r.vehicle_category_id = vc.id
GROUP BY vc.id, vc.name;
