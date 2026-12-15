# Data Dictionary

Types below are PostgreSQL types. `PK` means primary key, `FK` foreign key, and `UK` unique.

| Table | Purpose | Important columns |
|---|---|---|
| `passengers` | Passenger profiles | `id` PK, `phone_number` UK, optional unique `email`, `is_active` |
| `drivers` | Driver profiles | `id` PK, `phone_number` UK, `license_number` UK |
| `administrators` | Administrative identities | `id` PK, `phone_number` UK |
| `vehicle_categories` | Service categories | `id` PK, unique `name`, `base_fare` |
| `vehicles` | Vehicles registered by drivers | `id` PK, `driver_id` FK, `category_id` FK, unique `plate_number` |
| `cancellation_categories` | Available cancellation reasons and policy settings | `id` PK, `available_to`, `comment_required`, `fee`, `is_active` |
| `rides` | Passenger ride requests and outcomes | `id` PK, `passenger_id` FK, optional assigned driver/vehicle, requested category, `status`, `total_cost` |
| `ride_offers` | Driver offers for a ride | Composite PK `(ride_id, driver_id)`, offer status and timestamps |
| `ride_status_history` | History of ride statuses | `id` PK, `ride_id` FK, status, timestamp |
| `cancellations` | Cancellation details | `ride_id` PK/FK, cancelling party, category snapshot, comment, fee snapshot |
| `payments` | One payment record per ride | `ride_id` PK/FK, amount, status, method, paid timestamp |
| `reviews` | One review per ride | `ride_id` PK/FK, rating, optional comment |

## Notes

- Phone numbers are stored as text because they may contain `+` and leading zeroes.
- `NUMERIC(10,2)` is used for monetary values to avoid floating-point rounding behavior.
- `ride_offers` uses a composite primary key because a driver should have at most one offer record for a given ride.
- `payments.ride_id` is the primary key because this project allows at most one payment record per ride.
- `reviews.ride_id` is the primary key because this project allows at most one review per ride.
- `rides.vehicle_category_id` is the category requested by the passenger.
- `rides.driver_id` and `rides.vehicle_id` are NULL until a driver and matching vehicle are assigned.
