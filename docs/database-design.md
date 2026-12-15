# Database Design

## Entity relationship diagram

```mermaid
erDiagram
    PASSENGERS ||--o{ RIDES : requests
    DRIVERS ||--o{ VEHICLES : registers
    VEHICLE_CATEGORIES ||--o{ VEHICLES : classifies
    VEHICLE_CATEGORIES ||--o{ RIDES : requested_for
    DRIVERS o|--o{ RIDES : assigned_to
    VEHICLES o|--o{ RIDES : assigned_to
    RIDES ||--o{ RIDE_OFFERS : receives
    DRIVERS ||--o{ RIDE_OFFERS : receives
    RIDES ||--o{ RIDE_STATUS_HISTORY : records
    RIDES ||--o| CANCELLATIONS : may_have
    CANCELLATION_CATEGORIES ||--o{ CANCELLATIONS : classifies
    RIDES ||--o| PAYMENTS : may_have
    RIDES ||--o| REVIEWS : may_have

    PASSENGERS {
        int id PK
        string name
        string phone_number UK
        string email UK
    }
    DRIVERS {
        int id PK
        string name
        string phone_number UK
        string license_number UK
    }
    ADMINISTRATORS {
        int id PK
        string name
        string phone_number UK
    }
    VEHICLE_CATEGORIES {
        int id PK
        string name UK
        decimal base_fare
    }
    VEHICLES {
        int id PK
        int driver_id FK
        int category_id FK
        string plate_number UK
    }
    RIDES {
        int id PK
        int passenger_id FK
        int driver_id FK
        int vehicle_id FK
        int vehicle_category_id FK
        string status
        decimal total_cost
    }
    RIDE_OFFERS {
        int ride_id PK,FK
        int driver_id PK,FK
        string status
    }
    RIDE_STATUS_HISTORY {
        int id PK
        int ride_id FK
        string status
        timestamp changed_at
    }
    CANCELLATION_CATEGORIES {
        int id PK
        string name UK
        string available_to
        decimal fee
    }
    CANCELLATIONS {
        int ride_id PK,FK
        int category_id FK
        string cancelled_by
        string category_name
        decimal fee_amount
    }
    PAYMENTS {
        int ride_id PK,FK
        decimal total_amount
        string status
        string payment_method
    }
    REVIEWS {
        int ride_id PK,FK
        decimal rating
        string comment
    }
```

## Relationship summary

- One passenger can request many rides; each ride belongs to one passenger.
- One driver can register many vehicles; each vehicle belongs to one driver.
- One vehicle category can classify many vehicles and can be requested by many rides.
- A ride can have no driver/vehicle before acceptance. Once assigned, it stores both.
- A ride can receive multiple driver offers; a driver can receive multiple offers.
- Each ride has a status-history sequence.
- A ride can have at most one cancellation, one payment, and one review in this simplified model.

## Key integrity decisions

### Composite vehicle assignment foreign key

`rides(vehicle_id, driver_id, vehicle_category_id)` references `vehicles(id, driver_id, category_id)`. This ensures that the assigned vehicle belongs to the assigned driver and matches the category requested for the ride.

The check constraint on `rides` requires `driver_id` and `vehicle_id` to be either both NULL or both populated.

### Partial unique indexes

The passenger index allows only one active ride per passenger while preserving historical rides. The driver index allows only one active assigned ride per driver.

### Ride status history

An `AFTER INSERT OR UPDATE OF status` trigger creates a history row when a ride is created and whenever its status changes.

### Cancellation snapshots

A trigger checks that the selected category is active, is available to the cancelling party, and has a required comment if configured. It copies the category name and fee into the cancellation record so later category edits do not rewrite historical cancellation details.

## Normalization notes

The design separates passengers, drivers, vehicles, categories, rides, offers, payments, cancellations, and reviews into related tables. Repeating groups such as multiple vehicles or offers are stored as separate rows rather than repeated columns.

Some values are intentionally stored as snapshots:
- `rides.total_cost` records the amount associated with that ride.
- `cancellations.category_name` and `cancellations.fee_amount` preserve the category details at cancellation time.

These snapshots are historical facts, not accidental duplication.
