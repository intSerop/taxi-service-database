# Transactions, Indexing, Backup and Restore

## 1. Transaction Demonstration

Transactions ensure that database operations are treated as a single unit.

The demonstration used a temporary table to avoid modifying the project's actual data.

### Rollback

```sql
BEGIN;

INSERT INTO transaction_demo
VALUES (1, 'This change will be rolled back');

ROLLBACK;

SELECT * FROM transaction_demo;
```

**Expected result:** No rows are returned because the insertion was rolled back.

### Commit

```sql
BEGIN;

INSERT INTO transaction_demo
VALUES (2, 'This change will be committed');

COMMIT;

SELECT * FROM transaction_demo;
```

**Expected result:** One row is returned because the insertion was committed.

Both operations were successfully tested in pgAdmin.

## 2. Indexing Demonstration

The database uses several types of indexes:

- Primary-key indexes.
- Unique indexes.
- Partial unique indexes.

Two important partial unique indexes are:

- `one_active_ride_per_driver`
- `one_active_ride_per_passenger`

These indexes enforce business rules that prevent drivers and passengers from having conflicting active rides.

### Query execution plan

The following query was used to demonstrate index usage:

```sql
EXPLAIN ANALYZE
SELECT id, status
FROM rides
WHERE driver_id = 1
  AND status IN (
      'accepted',
      'to_pickup',
      'waiting',
      'in_progress'
  );
```

PostgreSQL used the `one_active_ride_per_driver` index.

The execution plan reported:

- Scan type: Index Scan
- Index: `one_active_ride_per_driver`
- Actual execution time: 0.007 ms
- Returned rows: 0

The query was successfully executed and the index usage was confirmed.


## 3. Backup and Restore

A backup and restore demonstration was performed using pgAdmin.

### Backup procedure

1. Right-click the `taxi_service` database.
2. Select **Backup**.
3. Choose the Custom format.
4. Select the backup file location.
5. Execute the backup.

The backup completed successfully.

### Restore procedure

1. Create a separate empty database.
2. Right-click the new database.
3. Select **Restore**.
4. Select the previously created backup file.
5. Execute the restore.

The restore completed successfully.

The restored database contained the same project structure and data as the original database.


