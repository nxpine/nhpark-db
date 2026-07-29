-- Sample data for nhpark
-- Truncate relevant tables and restart identity sequences so IDs begin at 1
BEGIN;

TRUNCATE TABLE booking, vehicle, locations, addresses, customers RESTART IDENTITY CASCADE;

INSERT INTO customers (name, email, dob, gender, phone_number) VALUES
  ('Alice Example','alice@example.com','1990-01-01','F','+1-555-0001'),
  ('Bob Example','bob@example.com','1985-05-20','M','+1-555-0002'),
  ('Carol Example','carol@example.com','1992-09-15','F','+1-555-0003');

INSERT INTO addresses (street, city, province, postal_code, country, phone_number, customer_id) VALUES
  ('123 Main St','Springfield','IL','62701','USA','+1-555-1001',1),
  ('456 Oak Ave','Springfield','IL','62702','USA','+1-555-1002',2);

INSERT INTO locations (description, address_id, customer_id) VALUES
  ('Downtown Garage',1,1),
  ('Airport Lot',2,2);

INSERT INTO vehicle (make, model, capacity, year, license_plate, color, customer_id) VALUES
  ('Toyota','Prius',4,2018,'ABC-123','Blue',1),
  ('Honda','Civic',4,2019,'XYZ-789','Red',2);

INSERT INTO booking (start_dt, end_dt, created_dt, customer_id, veh_id, status) VALUES
  (now(), now() + interval '2 hour', now(), 1, 1, 'CONFIRMED'),
  (now(), now() + interval '3 hour', now(), 2, 2, 'PENDING');

COMMIT;
