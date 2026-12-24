CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  email TEXT UNIQUE NOT NULL,
  password_hash TEXT NOT NULL
);

CREATE TABLE events (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  starts_at TIMESTAMPTZ NOT NULL
);

-- A seat's status (free, held or booked) is calculated, not stored.
-- A hold counts only while hold_expires_at is in the future.
CREATE TABLE seats (
  id SERIAL PRIMARY KEY,
  event_id INT NOT NULL REFERENCES events(id),
  label TEXT NOT NULL,
  held_by INT REFERENCES users(id),
  hold_expires_at TIMESTAMPTZ,
  UNIQUE (event_id, label)
);

-- UNIQUE on seat_id is the safety net against double booking.
-- UNIQUE (user_id, idempotency_key) stops a repeated payment from
-- creating a second booking.
CREATE TABLE bookings (
  id SERIAL PRIMARY KEY,
  user_id INT NOT NULL REFERENCES users(id),
  seat_id INT NOT NULL UNIQUE REFERENCES seats(id),
  idempotency_key TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE (user_id, idempotency_key)
);
