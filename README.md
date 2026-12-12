# B3 — relational databases coursework (Domein B Level 3)

School module "Werken met relationele databases" (see the original
`Concept B3 … v0.43.pdf`, `vragen b3.docx` and `eindopracht.txt`, kept
as-is). The runnable part is the `reis` (travel) final-assignment database.

## What the assignment was

Module B3 "Werken met relationele databases" (reader:
`Concept B3 … v0.43.pdf`, prerequisite for B4): exercises 1–9 build
and query a `Voetbal` database (primary keys, COUNT, joins, redundancy,
a junction table, normalization) — answered in `vragen b3.docx` — and
the final assignment on the `reis` travel database (questions a–c in
`eindopracht.txt`, answered with JOIN queries against `reis.sql`:
trips per customer, travelers to a destination, passengers per trip).

## Stack after modernization

- MySQL 8.0 via `docker-compose.yml` (project `B3`, service `mysql`,
  `127.0.0.1:3306`, root/rootpassword, database `reis`)
- `schema.sql` — the 2019 MariaDB dump rebuilt as clean MySQL 8:
  `utf8mb4` throughout, plain `int` (no display widths), one foreign key
  per relationship (the dump had duplicates), seed data unchanged
  (57 destinations, 22 customers, 28 trips, 23 bookings)
- `queries.sql` — the three final-assignment questions from
  `eindopracht.txt` as parameterized, runnable queries

## Run

```powershell
docker compose up -d   # from this folder; wait until healthy
docker exec -i mysql mysql -uroot -prootpassword reis < .\queries.sql
```

## Verify

The queries return: trips for customer 5 (Pieterman K.), travelers to
RABAT, and passengers of trip 21. A recorded run lives in
`b3-query-log.txt`. The original dump remains at
`database eindopdracht\reis.sql` for provenance.
