# SQL Warm-up: Freight Dispatch Register

Three independent SQLite exercises on fictional freight records. This is an original practice case, not a Harvard assignment or a solution to Cyberchase. Rates, dates and routes below are synthetic.

**Start here:** load [the fixture](seed.sql) and try the three tasks before opening the reference queries.

```sh
sqlite3 :memory:
.read sql-warmup/seed.sql
.headers on
.mode column
```

The `loads` table has a unique load ID, pickup date, origin, destination, equipment type, status, mileage and quoted rate. The quoted rate is an integer in USD; a missing quote is SQL `NULL` rather than zero. Dates use `YYYY-MM-DD`.

## Tasks

1. **Open van jobs.** List the ID, origin, destination and pickup date for cargo-van loads with status `open`. Sort by pickup date ascending, then by ID ascending.
2. **Check the July quote list.** List ID, pickup date and quoted rate for loads with pickups from July 1 through July 7, 2030, inclusive. Keep only known rates of at least $1,200 and sort by pickup date, then ID, both ascending. Include any status.
3. **Prioritize premium active jobs.** Among jobs that are either open or booked, with at least 500 miles and a known rate, show the three highest quotes. Return ID, equipment, mileage and quoted rate. Rank by quote descending, then mileage ascending, then ID ascending.

## Self-check

[Reference SQL](solutions/) and [expected TSV results](expected/) are provided for this original fixture. From the repository root, run `python3 -m unittest -v` to validate all reference queries and the other portfolio cases.
