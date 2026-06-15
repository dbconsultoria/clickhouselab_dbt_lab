# dbt — NYC Taxi ClickHouse Lab

dbt project that transforms the raw `nyc_taxi.trips` table into a layered
analytics schema inside the `nyc_taxi_dbt` database.

## Prerequisites

ClickHouse must be running on `localhost:8123` (see `../nyc-taxi-lab/docker-compose.yml`).

## Install

```bash
pip install dbt-clickhouse
```

## Commands

Run from the `dbt/` directory. Because `profiles.yml` lives here (not in `~/.dbt/`),
pass `--profiles-dir .` to every command.

```bash
# Validate connection and project config
dbt debug --profiles-dir .

# Install dbt Hub packages (none required currently, but good habit)
dbt deps --profiles-dir .

# Materialize all models
dbt run --profiles-dir .

# Run tests (not_null, accepted_values)
dbt test --profiles-dir .

# Generate and serve the documentation site
dbt docs generate --profiles-dir .
dbt docs serve --profiles-dir .
```

To force a full rebuild (recommended after first data load, especially for the materialized view):

```bash
dbt run --full-refresh --profiles-dir .
```

## Model layers

```
nyc_taxi.trips  (raw source — ClickHouse MergeTree, ~1M rows)
      │
      ▼
staging/stg_trips                view
      │  Clean column selection from the source. No transformations —
      │  explicit typing and straightforward renaming only.
      │
      ▼
intermediate/int_trips_enriched  view
      │  Derived fields added on top of staging:
      │    duration_minutes  — dateDiff('minute', pickup_datetime, dropoff_datetime)
      │    speed_mph         — trip_distance / (duration_minutes / 60)
      │    tip_pct           — tip_amount / fare_amount * 100
      │    time_of_day       — morning / afternoon / evening / night bucket
      │
      ▼
marts/
  fct_trips            table              (MergeTree — all enriched columns)
  agg_hourly_demand    materialized_view  (trip count + avg fare per hour of day)
  dim_payment_type     view               (stats grouped by payment method)
```

## Output schema

All materialized objects land in the `nyc_taxi_dbt` database in ClickHouse.
They are visible in the dbt Objects sidebar of the lab UI at http://localhost:8000.
