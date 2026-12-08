CREATE TABLE loads (
  load_id TEXT PRIMARY KEY,
  pickup_date TEXT NOT NULL,
  origin TEXT NOT NULL,
  destination TEXT NOT NULL,
  equipment TEXT NOT NULL CHECK (equipment IN ('cargo_van', 'box_truck')),
  status TEXT NOT NULL CHECK (status IN ('open', 'booked', 'delivered', 'cancelled')),
  mileage INTEGER NOT NULL CHECK (mileage > 0),
  quoted_rate_usd INTEGER CHECK (quoted_rate_usd >= 0)
);

INSERT INTO loads VALUES
  ('L01','2030-07-01','Columbus, OH','Dayton, OH','cargo_van','open', 74, 1200),
  ('L02','2030-07-03','Dallas, TX','Denver, CO','box_truck','booked', 790, 2400),
  ('L03','2030-07-03','Phoenix, AZ','Albuquerque, NM','cargo_van','open', 470, 1600),
  ('L04','2030-07-07','Omaha, NE','Chicago, IL','cargo_van','open', 510, NULL),
  ('L05','2030-07-07','Atlanta, GA','Tampa, FL','box_truck','open', 500, 2200),
  ('L06','2030-07-06','Nashville, TN','Pittsburgh, PA','box_truck','delivered', 570, 2700),
  ('L07','2030-07-08','Detroit, MI','St Louis, MO','cargo_van','open', 550, 2400),
  ('L08','2030-07-05','Memphis, TN','Cleveland, OH','box_truck','open', 650, 2200),
  ('L09','2030-07-02','Raleigh, NC','Richmond, VA','cargo_van','cancelled', 165, 900),
  ('L10','2030-06-30','Boise, ID','Portland, OR','cargo_van','open', 430, 1800),
  ('L11','2030-07-04','Columbus, OH','Fort Wayne, IN','cargo_van','open', 160, 1199),
  ('L12','2030-07-03','Fresno, CA','Sacramento, CA','cargo_van','open', 170, 950),
  ('L13','2030-07-08','Buffalo, NY','Indianapolis, IN','box_truck','booked', 500, 2200);
