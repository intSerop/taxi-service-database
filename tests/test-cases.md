# Test Cases

Run `sql/01_schema.sql`, `sql/02_seed_data.sql`, and `sql/03_views.sql` before running the validation queries.

| ID | Test | Expected result |
|---|---|---|
| TC-01 | Insert two passengers with the same phone number | Rejected by unique constraint |
| TC-02 | Insert a vehicle with a non-existent driver | Rejected by foreign key |
| TC-03 | Insert a ride with an unsupported status | Rejected by check constraint |
| TC-04 | Assign a vehicle to a different driver | Rejected by composite foreign key |
| TC-05 | Assign a vehicle whose category differs from the ride's requested category | Rejected by composite foreign key |
| TC-06 | Create two active rides for one passenger | Second insert/update rejected by partial unique index |
| TC-07 | Create two active assigned rides for one driver | Second insert/update rejected by partial unique index |
| TC-08 | Insert a cancellation category unavailable to the cancelling party | Rejected by cancellation trigger |
| TC-09 | Insert a cancellation without a required comment | Rejected by cancellation trigger |
| TC-10 | Change a ride status | A new status-history row is created automatically |
| TC-11 | Insert a second payment for the same ride | Rejected by primary key |
| TC-12 | Insert a rating outside 1–5 or not in half-point increments | Rejected by check constraint |

The validation SQL checks current sample data for common consistency problems. The table above describes additional manual tests that can be demonstrated during development or defense.
