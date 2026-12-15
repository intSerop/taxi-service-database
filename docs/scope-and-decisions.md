# Scope and Design Decisions

## Included

- Relational model for passengers, drivers, administrators, vehicles, categories, rides, offers, status history, cancellations, payments, and reviews.
- Primary keys, foreign keys, unique constraints, check constraints, and indexes.
- A trigger for automatic ride status history.
- A trigger for cancellation category validation and historical snapshots.
- Reporting views and example SQL queries.
- Sample data and validation queries.

## Deliberately not implemented

| Feature | Reason |
|---|---|
| Real driver matching | Requires application logic and live availability/location data. Offers are represented as rows. |
| GPS tracking | Requires a location service and frequent location updates. |
| Notifications | Belongs to application/integration logic. |
| Authentication and password storage | Not required for this database-focused deliverable. |
| Real payment processing | External payment integration; this project stores payment records only. |
| Automatic fare calculation | The project stores a recorded ride cost; pricing logic is not the focus. |
| Automatic 15-minute no-show timer | Requires a time-based workflow. The rule is documented, not scheduled by PostgreSQL. |
| Full status transition state machine | Status values and history are implemented; every operational transition is not enforced. |

## Simplifications

1. A driver may register multiple vehicles. The vehicle assigned to a ride is recorded when the ride is accepted. The project does not maintain a separate `current_vehicle_id` on the driver profile.
2. Driver/vehicle/category consistency is enforced by a composite foreign key.
3. The database allows at most one payment and one review per ride.
4. Payment amounts and ride costs are stored values; calculation is outside scope.
5. Status history records the status and timestamp. It does not record the identity of the actor who changed the status.

## Why these choices are acceptable

The goal is to demonstrate relational database design and PostgreSQL features, not to reproduce every operational detail of a commercial taxi platform. The omitted features can be discussed as possible future extensions during the defense.
