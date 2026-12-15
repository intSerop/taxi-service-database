# Requirements — Taxi Service Management Database

## 1. Purpose

The database stores the core information required to manage passengers, drivers, vehicles, ride requests, ride offers, ride outcomes, payments, cancellations, and reviews.

## 2. Users and capabilities

### Passenger
- Has a profile with a unique phone number and optional email.
- Can request rides by selecting a vehicle category and entering pickup and destination addresses.
- Can have only one active ride at a time.
- Can view ride history.
- Can cancel a ride before it starts, subject to the service's cancellation policy.
- Can pay for an eligible ride and review the driver after an eligible trip.

### Driver
- Has a profile with a unique phone number, optional email, and unique licence number.
- Can register multiple vehicles.
- Can receive ride offers and accept or reject them.
- Can have only one active assigned ride at a time.
- Can view assigned ride history.
- Can cancel an accepted ride before the trip starts.

### Administrator
- Has a profile for representing administrative responsibility in the database.
- Administrative workflows are not implemented in this database version.

## 3. Main business rules

1. Each ride belongs to one passenger.
2. A passenger can have many historical rides but at most one active ride.
3. A ride begins without an assigned driver or vehicle.
4. Once a driver accepts a ride, the ride stores the assigned driver and vehicle.
5. The assigned vehicle must belong to the assigned driver and have the category requested by the passenger.
6. A driver can have multiple registered vehicles but at most one active assigned ride.
7. A ride can have multiple offers, one per offered driver.
8. A driver can reject an offer without cancelling the passenger's ride.
9. Ride status changes are recorded in ride status history.
10. A ride can be completed, cancelled, or ended early.
11. A cancelled ride has one cancellation record.
12. Cancellation categories specify whether they are available to passengers, drivers, or both.
13. A cancellation category can require a comment and define a cancellation fee.
14. A ride has at most one payment record in this project.
15. A ride has at most one review in this project.
16. A review is associated with a ride; the ride identifies its passenger and driver.

## 4. Ride statuses

- `requested`
- `searching`
- `accepted`
- `to_pickup`
- `waiting`
- `in_progress`
- `completed`
- `cancelled`
- `ended_early`

The schema restricts status values. It records status changes but does not enforce every possible transition sequence.

## 5. Cancellation policy assumptions

- Passenger cancellation before driver arrival: no fee.
- Passenger cancellation after driver arrival: a fee may apply.
- Driver cancellation: no passenger cancellation fee.
- If the passenger does not arrive, the driver may select a no-show category after the assumed 15-minute waiting period.
- The 15-minute timing rule is documented but not automatically enforced by the database.

## 6. Payments and reviews

- Cancelled rides before trip start are not normally reviewed.
- Completed and early-ended rides may have a payment record.
- A review is associated with a ride and therefore refers to the passenger/driver recorded on that ride.
- The payment amount is stored; fare calculation and payment processing are outside scope.

## 7. Non-functional requirements

- Use relational tables with primary and foreign keys.
- Use constraints to reject invalid values.
- Use indexes for important uniqueness and active-ride rules.
- Provide sample data and useful SQL queries.
- Make the database reproducible from the scripts in this repository.
