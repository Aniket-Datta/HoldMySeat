# HoldMySeat

A seat booking app built so one seat is never sold to two people, even when many people try for it at the same moment.

> **Status:** in development. The database is ready. The API and the website are not built yet.

## How it will work

1. You open an event and pick a seat on the seat map.
2. The seat is held for you for 5 minutes, and nobody else can take it.
3. If you pay in time, the seat is booked. If you don't, it becomes free again.

Payments are simulated, so no real money is involved.

## Problems it is designed to solve

| Problem | Approach |
|---|---|
| Two people pick the same seat at the same moment | Lock the seat's row in PostgreSQL with `SELECT ... FOR UPDATE`. A unique constraint on bookings is the safety net. |
| Someone holds a seat and leaves | Every hold has an expiry time, and an expired hold counts as free. No background job is needed. |
| Someone presses Pay twice | Each payment attempt carries a unique key, so a repeated request returns the first booking. |

## Tech stack

- **Backend:** FastAPI, SQLAlchemy 2
- **Database:** PostgreSQL 16
- **Frontend:** React with Vite
- **Tests:** pytest, httpx
- **Running it:** Docker Compose

## Start the database

You need [Docker](https://docs.docker.com/get-started/get-docker/).

1. Copy `.env.example` to `.env` and set your own password.
2. Start PostgreSQL:

   ```bash
   docker compose up -d
   ```

3. Check that the four tables exist:

   ```bash
   docker compose exec db psql -U app -d booking -c "\dt"
   ```

PostgreSQL loads `backend/schema.sql` only when the database is first created. After changing that file, run `docker compose down -v` and start again. This deletes all data in the database.

## License

[MIT](LICENSE)
